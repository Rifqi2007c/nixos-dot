{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings.user = {
      name = "Rifqi2007c";
      email = "rifqiismadi9@gmail.com";
    };
  };

  home.username = "rifqi";
  home.homeDirectory = "/home/rifqi";
  home.stateVersion = "26.05";
  programs.bash = {
    enable = true;
  };

  home.pointerCursor = {
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.vimix-cursors;
    name = "Vimix-white-cursors";
    size = 24;
  };

  ### set default app in thunar
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [ "thunar.desktop" ];
      "image/jpeg" = [ "mpv.desktop" ];
      "image/png" = [ "mpv.desktop" ];
      "video/mp4" = [ "mpv.desktop" ];
    };
  };
}
