{ pkgs, ... }:

{
  # enable Ghostty's systemd user service for faster launches
  systemd.packages = [ pkgs.ghostty ];

  systemd.user.services."app-com.mitchellh.ghostty" = {
    wantedBy = [ "default.target" ];

    # this keeps nix from clobbering the environment path that has our packages set
    enableDefaultPath = false;
  };
}
