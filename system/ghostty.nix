{ pkgs, ... }:

{
  # enable Ghostty's systemd user service for faster launches
  systemd.packages = [ pkgs.ghostty ];

  systemd.user.services."app-com.mitchellh.ghostty" = {
    # only start once Niri notifies that it's ready
    wantedBy = [ "graphical-session.target" ];

    # stop/restart with the session (like noctalia does)
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    # keep session PATH (don't replace with systemd's default)
    enableDefaultPath = false;

    serviceConfig = {
      # avoid the startup race caused by the default (notify-reload)
      Type = "notify";
      ReloadSignal = "SIGHUP";

      # restart if the service fails with a one second delay
      Restart = "on-failure";
      RestartSec = "1";
    };
  };
}
