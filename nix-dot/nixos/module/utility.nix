{ config, pkgs, ... }:

{
  environment.systemPackages = [
    ### terminal utility
    pkgs.efibootmgr # boot entries manager
    pkgs.fastfetch # cool terminal system display
    pkgs.ffmpeg # multimedia manipulator/decoder
    pkgs.imagemagick # image manipulator
    pkgs.yt-dlp # any site video downloader
    pkgs.aria2 # download manager. similar to fdm but in terminal
    pkgs.btop # cool terminal task manager/viewer
    pkgs.xdg-utils
    pkgs.exo
  ];
 
  ### thunar and its dependecies (GUI file manager)
  programs.xfconf.enable = true;
  services.gvfs.enable = true;
  services.tumbler.enable = true;
  programs.thunar.enable = true;
  programs.thunar.plugins = with pkgs; [
    thunar-volman
    thunar-archive-plugin
  ];

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  environment.pathsToLink = [ "/share" ];

  ### tablet support (opentabletdriver)
  hardware.opentabletdriver.enable = true;
  hardware.uinput.enable = true;
  boot.kernelModules = [ "uinput" ];
}
