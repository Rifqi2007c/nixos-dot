{ pkgs, config, inputs, ... }:

{
 environment.systemPackages = [
   # momoisay by: https://github.com/Mon4sm/momoisay
   # written in C
   (pkgs.callPackage /home/rifqi/nix-selfbuild/Momoisay/default.nix {})

   # lazyspotify by: https://github.com/dubeyKartikay/lazyspotify
   # written in go
   # NOTE: you need to build need build go-librespot:
   # https://github.com/dubeyKartikay/go-librespot
   # then in lazyzpotify-config, and point librespot.daemon.cmd to go-librespot binary
   # librespot.daemon.cmd: path/to/daemon
   #(pkgs.callPackage /home/rifqi/nix-selfbuild/lazyspotify/package.nix {})
 ];

 # required for lazyspotify
 #services.gnome.gnome-keyring.enable = true;
 #security.pam.services.login.enableGnomeKeyring = true;
 services.gnome.gcr-ssh-agent.enable = false;
 #environment.variables.XDG_RUNTIME_DIR = "/run/user/$UID";
}
