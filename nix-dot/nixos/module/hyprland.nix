{ config, pkgs, inputs, ... }:

{
  programs.hyprland = {
    enable = true;
    # set the flake package
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    # make sure to also set the portal package, so that they are in sync
    portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };

  environment.systemPackages = [
   pkgs.wev # wayland event viewer

   pkgs.playerctl # for media-player notification
   pkgs.brightnessctl # for brightness control (laptop keyboard)

   # screenshot
   pkgs.grim
   pkgs.slurp

   # you know what this is for
   pkgs.kitty

   # desktop usage
   pkgs.rofi
   pkgs.waybar
   pkgs.cava
   pkgs.awww
   pkgs.swaynotificationcenter
   pkgs.networkmanagerapplet
   pkgs.pavucontrol
  ];
}
