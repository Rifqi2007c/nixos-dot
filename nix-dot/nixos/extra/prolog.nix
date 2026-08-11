{ pkgs, config, ... }:

{
  environment.systemPackages = [
    pkgs.swi-prolog
    pkgs.swi-prolog-gui
    pkgs.gprolog
  ];
}
