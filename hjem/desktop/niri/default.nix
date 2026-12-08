{ username, ... }:

{
  hjem.users.${username}.files = {
    ".config/niri/config.kdl".source = ./config.kdl;
    ".config/niri/input-output.kdl".source = ./input-output.kdl;
    ".config/niri/layout.kdl".source = ./layout.kdl;
    ".config/niri/overview.kdl".source = ./overview.kdl;
    ".config/niri/misc.kdl".source = ./misc.kdl;
    ".config/niri/window-rules.kdl".source = ./window-rules.kdl;
    ".config/niri/binds.kdl".source = ./binds.kdl;
  };
}
