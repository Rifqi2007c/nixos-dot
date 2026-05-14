{ config, pkgs, inpts, ... }:

{
  imports = [
      ### bootloader(grub) and login manager(sddm)
      ./boot-log/bootloader.nix
      ./boot-log/the-index-sddm.nix

      ### collect garbage
      ./garbage.nix

      ### basic usage
      ./module/hyprland.nix
      ./module/base.nix
      ./module/nixvim.nix
      ./module/xfce.nix

      ### extra stuff
      ./extra/extra.nix # steam included
      ./extra/davincibox.nix
      ./extra/selfbuild.nix
      ./extra/appimage.nix
    ];
}
