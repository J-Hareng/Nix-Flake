{ ... }:
let
  battery_thresh = 80;
in
{

  services.upower.enable = true;
  powerManagement.enable = true;

  services.tlp = {
    enable = true;
    settings = {

      START_CHARGE_THRESH_BAT0 = battery_thresh;
      STOP_CHARGE_THRESH_BAT0 = battery_thresh;
      CHARGE_STOP_THRESHOLD = battery_thresh;


      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

      CPU_MIN_PERF_ON_AC = 0;
      CPU_MAX_PERF_ON_AC = 100;
      CPU_MIN_PERF_ON_BAT = 0;
      CPU_MAX_PERF_ON_BAT = 20;

      WIFI_PWR_ON_AC = "off";
      WIFI_PWR_ON_BAT = "off";

      RADEON_DPM_PERF_LEVEL_ON_AC = "auto";
      RADEON_DPM_PERF_LEVEL_ON_BAT = "auto";
    };
    pd.enable = true;
  };
}
