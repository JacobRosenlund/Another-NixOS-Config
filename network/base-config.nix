{ ... }:

{
  systemd.services.NetworkManager-wait-online.enable = false;

  networking = {
    hostName = "nixos-framework";
    networkmanager.enable = true;
    # networkmanager.dns = "none";
        
    # nameservers = [ "127.0.0.1" "::1" ];
  };
  networking.firewall.enable = false;

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
}
