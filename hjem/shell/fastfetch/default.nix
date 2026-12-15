{ username, ... }:

{
  hjem.users.${username}.files = {
    ".config/fastfetch/config.jsonc".source = ./config.jsonc;
  };
}
