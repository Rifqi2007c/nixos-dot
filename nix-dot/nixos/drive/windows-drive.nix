{ config, ... }:

{
  # mount drive (windows drive)
  boot.supportedFilesystems = [ "ntfs" ];
  fileSystems."/mnt/windows" = {
    device = "/dev/disk/by-uuid/F076427F76424696";
    fsType = "ntfs-3g";
    options = [ "uid=1000" "gid=100" "umask=000"];
  };

}
