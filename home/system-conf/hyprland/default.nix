{ pkgs, inputs, config, ... }:

let
  hyprDir = "${config.home.homeDirectory}/nix-config/home/system-conf/hyprland/hypr";
in
{
  home.packages = [ pkgs.gcr_3 ];

  services.gnome-keyring.enable = true;

  xdg.configFile."hypr".source = config.lib.file.mkOutOfStoreSymlink hyprDir;
}
