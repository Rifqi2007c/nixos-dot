{ pkgs, inputs, ... }:
{
  # Enable Niri
  programs.niri.enable = true;

  # install package
  environment.systemPackages = with pkgs; [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    # ... maybe other stuff
    pywalfox-native
    xwayland-satellite
    adw-gtk3
  ];
  
  # Xwayland support
  services.xserver.enable = true;

  # pywalfox support
  nixpkgs.config.firefox.nativeMessagingHosts.pywalfox = true;

}
