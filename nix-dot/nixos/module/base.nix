
{ config, pkgs, inputs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # default shell
  programs.fish.enable = true;
  users.defaultUserShell = pkgs.fish;

  # nix dynamic linker
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    libGL
    # Add other common libraries here if needed (e.g., glib, xorg.libX11)
  ];

  # security stuff
  security.polkit.enable = true;

  # ssh key. if you use this you might want to change it or not just remove it
  programs.ssh.startAgent = true;
    users.users."rifqi".openssh.authorizedKeys.keyFiles = [
    ./ssh/id_ed25519.pub
  ];

  # other packages
  environment.systemPackages = [
    pkgs.firefox # web browser
    pkgs.kitty # terminal emulator

    pkgs.libnotify # notifications
    pkgs.brightnessctl # monitor brightness control
    pkgs.mpv # multimedia viewer

    pkgs.openssh
    pkgs.git

    pkgs.zip
    pkgs.unzip
    pkgs._7zip-zstd
    pkgs.rar
    pkgs.unrar

    pkgs.nix-prefetch-github

    pkgs.starship

    pkgs.python313
  ];

  # disable usb port suspend
  boot.kernelParams = [ "usbcore.autosuspend=-1" ];

  # kill proscess when log out
  systemd.services."user@".serviceConfig.KillMode = "mixed";
  services.logind.settings.Login.killUserProcesses = true;
}


