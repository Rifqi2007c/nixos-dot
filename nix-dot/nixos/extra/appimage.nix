{ pkgs, ... }:
let
  osulazer = pkgs.makeDesktopItem {
    name = "osulazer";
    desktopName = "Osu!Lazer";
    exec = "gamemoderun /home/rifqi/appimage/osu.AppImage";
    icon = "application-x-executable"; #optional
    terminal = false;
    categories = [ "Application" ];
  };

  krita = pkgs.makeDesktopItem {
    name = "krita";
    desktopName = "Krita";
    exec = "/home/rifqi/appimage/krita-5.3.1-x86_64.AppImage";
    icon = "application-x-executable";
    terminal = false;
    categories = [ "Application" ];
  };

  arduino-ide = pkgs.makeDesktopItem {
    name = "arduino-ide";
    desktopName = "Arduino-ide";
    exec = "/home/rifqi/appimage/arduino-ide_2.3.8_Linux_64bit.AppImage";
    icon = "application-x-executeable";
    terminal = false;
    categories = [ "Application" ];
  };
in 
{
 programs.appimage.enable = true;
 programs.appimage.binfmt = true;
 programs.appimage.package = pkgs.appimage-run.override 
 {
   extraPkgs = pkgs: 
   [
    pkgs.icu
    pkgs.libxcrypt-legacy
    pkgs.python312
    pkgs.python312Packages.torch
   ]; 
 };

  environment.systemPackages = [ 
    krita
    osulazer
    arduino-ide

    (pkgs.writeShellScriptBin "krita" ''
      exec /home/rifqi/appimage/krita-5.3.1-x86_64.AppImage "$@"
    '')
    (pkgs.writeShellScriptBin "osulazer" ''
      exec gamemoderun /home/rifqi/appimage/osu.AppImage "$@"
    '')
    (pkgs.writeShellScriptBin "arduino-ide" ''
      exec /home/rifqi/appimage/arduino-ide_2.3.8_Linux_64bit.AppImage "$@"
    '')
  ];
}

