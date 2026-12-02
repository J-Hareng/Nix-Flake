{ pkgs, pkgs-stable, config, ... }:
let
  compleation_config = '' 
    PARAMETER num_ctx 4096
    PARAMETER temperature 0.2
    PARAMETER top_p 0.9
    PARAMETER top_k 40
    PARAMETER repeat_penalty 1.05
    PARAMETER num_predict 64
    PARAMETER stop "<|endoftext|>"
    PARAMETER stop "<|fim_pad|>"
    PARAMETER stop "<|fim_prefix|>"
    PARAMETER stop "<|fim_suffix|>"
    PARAMETER stop "<|fim_middle|>"
  '';

  modelfile-qwen15b = pkgs.writeText "Modelfile-qwen2.5-coder-1.5b-4k" ''
    FROM qwen2.5-coder:1.5b
    ${compleation_config}
  '';

  modelfile-qwen3b = pkgs.writeText "Modelfile-qwen2.5-coder-3b-4k" ''
    FROM qwen2.5-coder:3b
    ${compleation_config}
  '';

  modelfile-gpt-oss-20b = pkgs.writeText "Modelfile-gpt-oss-20b-32k" ''
    FROM gpt-oss:20b
    PARAMETER num_ctx 32768
  '';

  modelfile-qwen3-coder-30b = pkgs.writeText "Modelfile-qwen3-coder-30b-32k" ''
    FROM qwen3-coder:30b
    PARAMETER num_ctx 32768
  '';
in
{
  environment.systemPackages = [
    pkgs.llama-cpp
    pkgs.ollama
    pkgs.opencode
  ];
  users.users.ollama = {
    isSystemUser = true;
    group = "ollama";
  };
  users.groups.ollama = { };

  services.ollama = {
    enable = true;
    package = pkgs.ollama-vulkan;
    host = "0.0.0.0";

    environmentVariables = {
      OLLAMA_IGPU_ENABLE = "1";
      OLLAMA_KEEP_ALIVE = "30m";
      OLLAMA_CONTEXT_LENGTH = "32768";
    };
  };

  systemd.services.ollama-create-models = {
    description = "Create Models";
    after = [ "ollama.service" ];
    requires = [ "ollama.service" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;

      User = "ollama";
      Group = "ollama";
    };

    script = ''
      set -eu
      OLLAMA_BIN="${config.services.ollama.package}/bin/ollama"

      for i in $(seq 1 30); do
        if $OLLAMA_BIN list >/dev/null 2>&1; then
          break
        fi
        sleep 1
      done

      $OLLAMA_BIN create coder:1.5b -f ${modelfile-qwen15b}
      $OLLAMA_BIN create coder:3b -f   ${modelfile-qwen3b}

      $OLLAMA_BIN create hakira-general -f ${modelfile-gpt-oss-20b}
      $OLLAMA_BIN create hakira-coder   -f ${modelfile-qwen3-coder-30b}
    '';
  };

  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 11434 5554 ];

  services.searx = {
    enable = true;
    environmentFile = "/etc/secrets/searx-secret.env";
    settings = {
      server = {
        port = 5554;
        bind_address = "0.0.0.0"; # Firewall begrenzt es auf Tailscale
        secret_key = "@SEARX_SECRET_KEY@"; # wird aus der Datei ersetzt
        limiter = false;
      };
      search.formats = [ "html" "json" ];
    };
  };


  boot.kernelParams = [ "ttm.pages_limit=5242880" ];
}
