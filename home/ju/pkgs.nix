{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    #Apps
    #----HKA
    slack
    # vscode
    vscodium

    element-desktop
    jetbrains.datagrip
    jetbrains.clion

    wireshark
    obsidian
    xournalpp
    cdrkit

    # -- Tools
    bruno
    sable-unwrapped

    # -- Privat
    steam
    tidal-hifi
    chromium
    vesktop
    discord

    speedtest-cli

    # TUI goofing around
    chess-tui
    cbonsai

  ];
}
