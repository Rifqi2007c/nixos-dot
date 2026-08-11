{ config, package, ... }:

{
  environment.systemPackages = [
    # for dvd/cd read/write
    pkgs.udftools
    pkgs.libcdio
    pkgs.dvdplusrwtools
    pkgs.cdrtools
    pkgs.cdrdao
  ];

  # gui program for burn cd/dvd and its permission
  programs.k3b.enable = true;
  users.users.rifqi.extraGroups = [ "cdrom" "optical" ];
}
