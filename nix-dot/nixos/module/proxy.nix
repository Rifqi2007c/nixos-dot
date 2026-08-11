{ config, ... }:

{
  # Configure network proxy if necessary
  networking.proxy.default = "http://192.168.49.1:8282";
  networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";
}
