{ pkgs, lib, ... }:
let
  # Script to enable the virtual display and disable physical ones
  virtual-on = pkgs.writeScript "sunshine-virtual-on" ''
    #!${lib.getExe pkgs.fish}
    hyprctl keyword monitor "DP-3, disable"
    hyprctl keyword monitor "DP-5, disable"
    hyprctl keyword monitor "HDMI-A-2, 2560x1440@60, 0x0, 1"
    sleep 1
    hyprctl dispatch focusmonitor HDMI-A-2
  '';

  # Script to reverse the process
  virtual-off = pkgs.writeScript "sunshine-virtual-off" ''
    #!${lib.getExe pkgs.fish}
    hyprctl keyword monitor "HDMI-A-2, disable"
    hyprctl keyword monitor "DP-5, 1920x1080@60, 0x0, 1, transform, 3"
    hyprctl keyword monitor "DP-3, 3840x2160@120, 1080x0, 1"
    sleep 1
    hyprctl dispatch focusmonitor DP-3
  '';
in
{
  services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
    settings = {
      output_name = "HDMI-A-2"; # The virtual display Sunshine should capture
    };
    applications.apps = [
      {
        name = "Desktop";
        prep-cmd = [
          { do = "${virtual-on}"; undo = "${virtual-off}"; }
        ];
      }
    ];
  };
}
