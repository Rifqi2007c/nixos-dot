{ config, pkgs, inpts, ... }:

{
  imports = [
      ### bootloader(grub) and login manager(sddm)
      ./boot-log/bootloader.nix
      ./boot-log/the-index-sddm.nix

      ### collect garbage
      ./garbage.nix

      ### basic usage
      ./module/base.nix
      ./module/theme.nix
      ./module/pywal.nix
      ./module/utility.nix
      ./module/hyprland.nix # hyprland WM
      #./module/noctalia.nix # niri + noctalia shell
      ./module/nixvim.nix
      #./module/xfce.nix    #XFCE desktop
      #./module/proxy.nix # this module is only for me

      ### extra stuff
      ./extra/extra.nix # steam included
      ./extra/davincibox.nix
      ./extra/selfbuild.nix
      ./extra/appimage.nix
      ./extra/entries.nix
      ./extra/prolog.nix
      ##./extra/xampp.nix

      ### external drive / windows drive
      ./drive/windows-drive.nix # this line is will most likely not work on any other computer that is not my laptop so dont use it.
                                # only for my usage. you could use this as a guide to mount your own windows drive
    ];
}
