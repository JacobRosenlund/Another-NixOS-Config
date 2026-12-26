{ pkgs, ... }:

{
  virtualisation.containers = {
    enable = true;
    registries.settings = {
        "unqualified-search-registries" = [ "docker.io" ];
    };
  };
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
  };

  environment.systemPackages = with pkgs; [
    dive
    podman-tui
    podman-compose
  ];

  users.users.jacobr = {
    extraGroups = [ "podman" ];
  };
}
