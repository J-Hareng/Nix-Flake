{ pkgs, inputs, ... }:

{
  home.packages =
    with pkgs;
    [
      amdgpu_top

      thunderbird
      firefox
      gimp
      gcolor3

      libreoffice
      hunspellDicts.de-de
      hunspellDicts.en-us

      procps
      nwg-look

      lsd
      wiremix

      nautilus
      gnome-calendar
      gnome-themes-extra
      gnome-calculator
      eog
      celluloid

      #Screenshots
      grim
      slurp
      satty
      wayfreeze

      waypaper
      awww

      material-symbols

      fastfetch

      brightnessctl
      sunsetr
    ]
    ++ [
      inputs.hyprmod.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
}
