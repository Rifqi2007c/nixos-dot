
{ config, pkgs, inputs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # default shell
  programs.fish.enable = true;
  users.defaultUserShell = pkgs.fish;

  # nix dynamic linker
  programs.nix-ld.enable = true;

  # ssh key
  programs.ssh.startAgent = true;
    users.users."rifqi".openssh.authorizedKeys.keyFiles = [
    ./ssh/id_ed25519.pub
  ];

  # fonts
  fonts.packages = [
    pkgs.nerd-fonts._0xproto
    pkgs.noto-fonts-cjk-sans
  ];
 
 # thunar
  services.gvfs.enable = true;
  services.tumbler.enable = true;

  programs.xfconf.enable = true;
  programs.dconf.enable = true;

  programs.thunar.enable = true;
  programs.thunar.plugins = with pkgs; [
    thunar-volman
    thunar-archive-plugin
  ];

 # other packages
  environment.systemPackages = [
   pkgs.efibootmgr

   pkgs.playerctl
   pkgs.libnotify
   pkgs.brightnessctl
   pkgs.ffmpeg
   pkgs.yt-dlp
   pkgs.feh
   pkgs.mpv

   pkgs.openssh
   pkgs.git

   pkgs.zip
   pkgs.unzip

   pkgs.nix-prefetch-github
   pkgs.aria2

   pkgs.adapta-gtk-theme
   pkgs.tela-circle-icon-theme
   pkgs.nwg-look
   pkgs.vimix-cursors

   pkgs.btop
   pkgs.gvfs
   pkgs.gparted 
   pkgs.kitty

   pkgs.fastfetch
   pkgs.starship
   pkgs.pywal16
   pkgs.imagemagick

   pkgs.thunar
   pkgs.gvfs

   pkgs.python313
 ];

 # mount drive (windows drive)
 boot.supportedFilesystems = [ "ntfs" ];
 fileSystems."/mnt/windows" = {
   device = "/dev/disk/by-uuid/F076427F76424696";
   fsType = "ntfs-3g";
   options = [ "uid=1000" "gid=100" "umask=000"];
 };

   # Enable OpenTabletDriver
  hardware.opentabletdriver.enable = true;

  # Required by OpenTabletDriver
  hardware.uinput.enable = true;
  boot.kernelModules = [ "uinput" ];

  # disable usb port suspend
  boot.kernelParams = [ "usbcore.autosuspend=-1" ];

 # kill proscess when log out
 systemd.services."user@".serviceConfig.KillMode = "mixed";
 services.logind.settings.Login.killUserProcesses = true;
}


