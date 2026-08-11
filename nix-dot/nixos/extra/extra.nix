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
    pkgs.wine
    pkgs.steam-run

    pkgs.prismlauncher 

    pkgs.blender
    pkgs.libreoffice
    pkgs.obsidian
    pkgs.obs-studio
    pkgs.audacity
    pkgs.lmms

    pkgs.spotify
    pkgs.vesktop
 ];
}
