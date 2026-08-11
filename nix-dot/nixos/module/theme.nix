{ config, pkgs, ...}:

{
  # fonts
  fonts.packages = [
    pkgs.nerd-fonts._0xproto
    pkgs.noto-fonts-cjk-sans
  ];

  programs.dconf.enable = true; # use for dynamic theme with pywal

  environment.systemPackages = [
    pkgs.nwg-look # theme manager

    pkgs.vimix-cursors
    pkgs.adapta-gtk-theme
    pkgs.tela-circle-icon-theme
  ];
}
