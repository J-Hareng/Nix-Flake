{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    #Apps
    #----HKA
    slack

    # vscode
    vscodium

    jetbrains.datagrip
    # jetbrains.clion

    wireshark
    obsidian
    xournalpp
    cdrkit

    # -- Tools
    bruno

    # -- Privat
    steam
    chromium
    vesktop
    easyeffects

    speedtest-cli

    # TUI goofing around
    chess-tui
    cbonsai

  ];
}
