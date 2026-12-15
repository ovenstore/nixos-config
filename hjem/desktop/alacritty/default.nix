{ username, ... }:

{
  hjem.users.${username}.files.".config/alacritty/alacritty.toml".source = ./alacritty.toml;
}
