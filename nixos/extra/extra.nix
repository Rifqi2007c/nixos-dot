{ config, pkgs, ... }:

{
 programs.steam = {
   enable = true;
   dedicatedServer.openFirewall = true;
 };

 # required by steam workshop
 hardware.graphics.enable32Bit = true;

 programs.gamemode.enable = true;

 environment.systemPackages = [
   pkgs.protonup-ng
   pkgs.gamescope

   pkgs.prismlauncher

   pkgs.spotify
   pkgs.obsidian
   pkgs.vesktop
   pkgs.blender
 ];
}
