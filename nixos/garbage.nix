{ pkgs, lib, config, ... }:

{
 nix.gc = {
  automatic = true;
  dates = "weekly";
  options = "--delete-older-than 7d"; # Optional: deletes files older than 7 days
};

}
