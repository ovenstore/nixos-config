{ pkgs, username, ... }:

{
  hjem.users.${username}.packages = with pkgs; [
    # Essential Desktop Apps
    brave
    ghostty
    obsidian
    nautilus
    keepassxc
    vscode
    zathura

    # Extra Desktop Apps
    code-cursor
    discord
    gthumb
    telegram-desktop
    tor-browser
    vlc

    # Unity
    unityhub
    # dotnet-sdk_9
    dotnet-sdk_10

    # Niri support
    xwayland-satellite
  ];
}
