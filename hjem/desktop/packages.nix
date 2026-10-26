{ pkgs, username, ... }:

{
  hjem.users.${username}.packages = with pkgs; [
    # Essential Desktop Apps
    brave
    firefox
    ghostty
    obsidian
    nautilus
    keepassxc
    vscode

    # Extra Desktop Apps
    code-cursor
    discord
    gthumb
    telegram-desktop
    tor-browser

    # Unity
    unityhub
    dotnet-sdk_9

    # Niri support
    xwayland-satellite
  ];
}
