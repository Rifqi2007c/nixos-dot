{ pkgs, ... }:

# NOTE: remove the bootloader from configuration.nix if you havent already
# custom grub bootloader from https://github.com/Rifqi2007c/the-index-grub-bootloader
# you can change the resolution by rename the-index-<1920x1080> to something else (there two mode available):
# 1920x1080
# 1024x768

let
theme = pkgs.stdenv.mkDerivation {
  name = "the-index-1920x1080";
  src = pkgs.fetchFromGitHub {
    owner = "Rifqi2007c";
    repo = "the-index-grub-bootloader";
    rev = "396ba5cc570ed37b20177c36e4b50d9db54c2e2b";
    hash = "sha256-VLQacZLLazgtk4MgIppR8pNHIxHk6uoeuoYuYBr/+Mg=";
  };
  installPhase = "cp -r the-index-1920x1080 $out";
};
in
{
    # Bootloader.
  boot.loader = {
  efi = {
    canTouchEfiVariables = true;
    #efiSysMountPoint = "/boot"; # Adjust mount point if necessary
  };
  grub = {
    enable = true;
    efiSupport = true;
    device = "nodev"; # "nodev" is standard for EFI/UEFI
    useOSProber = true; # Highly recommended for dual-booting
    theme = theme;
    };
  };
}
