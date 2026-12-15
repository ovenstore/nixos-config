{ inputs, pkgs, ... }:

{
  # Niri
  programs.niri.enable = true;


  # Hyprland
  programs.hyprland = {
    enable = true;

    withUWSM = true;
    xwayland.enable = true;
  };


  # Noctalia Greeter
  services.displayManager.noctalia-greeter = {
    enable = true;

    package = inputs.noctalia-greeter.packages.${pkgs.stdenv.hostPlatform.system}.default;

    settings = {
      session.default = "niri";

      clock.enabled = false;

      appearance.hide_logo = true;
    };
  };
}
