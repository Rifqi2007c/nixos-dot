{ pkgs, ... }:

let
  mindustry = pkgs.makeDesktopItem {
    name = "mindustry";
    desktopName = "Mindustry";
    exec = "steam-run /home/rifqi/entries/mindustry/Mindustry";
    icon = "application-x-executable"; #optional
    terminal = false;
    categories = [ "Application" ];
  };
in

{
  environment.systemPackages = [
    mindustry

    (pkgs.writeShellScriptBin "mindustry" ''
      exec steam-run /home/rifqi/entries/mindustry/Mindustry "$@"
    '')
  ];
}
