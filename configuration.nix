{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./kanata.nix
      ./zsh.nix
      ./stylix.nix
      ./hyprland.nix
      ./syncthing.nix
      ./radio.nix
      ./games/steam.nix
      ./games/vintagestory.nix
      ./games/ksp.nix
      ./games/retroarch.nix
      ./games/minecraft.nix
      ./virtualisation.nix
      ./podman.nix

      ./network/base-config.nix
      ./network/tailscale.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.grub.device = "nodev";

  # systemd.services.NetworkManager-wait-online.enable = false;

  hardware.intelgpu.driver = "xe";

  boot = {
    plymouth.enable = true;
    consoleLogLevel = 0;
    # initrd.verbose = false;
    kernelParams = [
      "quiet"
      "udev.log_level=3"
      "systemd.show_status=auto"
      "i915.force_probe=!a721"
      "xe.force_probe=a721"
    ];
  };

  swapDevices = [ {
    device = "/var/lib/swapfile";
    size = 16*1024;
  } ];
  services.logind = {
    settings = {
      Login = {
        HandleLidSwitch = "suspend";
        HandlePowerKey = "suspend";
        HandlePowerKeyLongPress = "poweroff";
      };
    };
  };
  systemd.sleep.settings.Sleep = {
    HibernateDelaySec = "1h";
  };

  fileSystems = {
    "/".options = [ "compress=zstd" ];
    "/home".options = [ "compress=zstd" ];
    "/nix".options = [ "compress=zstd" ];
  };

  services.chrony = {
    enable = true;
    enableNTS = true;
    servers = [ "time.cloudflare.com" ];
  };

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  # networking.hostName = "nixos-framework";
  # networking.networkmanager.enable = true;
  # services.avahi = {
  #   enable = true;
  #   nssmdns4 = true;
  #   openFirewall = true;
  # };

  time.timeZone = "America/Denver";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # services.xserver.enable = true;

  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  hardware.bluetooth.enable = true;
  boot.extraModprobeConfig = '' options bluetooth disable_ertm=1 '';

  services.power-profiles-daemon.enable = true;

  services.upower.enable = true;
  services.upower.criticalPowerAction = "Hibernate";

  services.printing.enable = true;

  boot.initrd.kernelModules = [ "pinctrl_tigerlake" ];
  hardware.sensor.iio.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  services.libinput.enable = true;

  users.users.jacobr = {
    isNormalUser = true;
    description = "Jacob Rosenlund";
    extraGroups = [ "wheel" "dialout" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      
    ];
  };

  environment.systemPackages = with pkgs; [
    brightnessctl
    playerctl
    zoxide
    fzf
    tmux
    git
    kitty
    stow
    yazi
    brave
    mullvad-browser
    mpvpaper
    kdePackages.dolphin
    kdePackages.ark
    _7zz
    unzip
    unrar
    tor-browser
    obsidian
    _1password-gui
    libnotify
    libinput
    wl-clipboard
    pavucontrol
    qbittorrent
    lazygit
    vlc
    gimp
    bc
    picard
    puddletag
    libreoffice
    calibre
    xdg-utils
    btop
    glow
    hexyl
    rpcs3
    angryipscanner
    nmap
    lollypop
    ruff
    lua-language-server
    eden
    obs-studio
    zulu
    hyprshot
    ripgrep
  ];

  environment.sessionVariables = rec {
    XDG_CACHE_HOME  = "$HOME/.cache";
    XDG_CONFIG_HOME = "$HOME/.config";
    XDG_DATA_HOME   = "$HOME/.local/share";
    XDG_STATE_HOME  = "$HOME/.local/state";

    XDG_BIN_HOME    = "$HOME/.local/bin";
    PATH = [ "${XDG_BIN_HOME}" ];

    EDITOR    = "nvim";
    DOCUMENTS = "$HOME/Documents";
    DOWNLOADS = "$HOME/Downloads";
    MUSIC     = "$HOME/Audio";
    PICTURES  = "$HOME/Pictures";
    TEMPLATES = "$HOME/Templates";
    VIDEOS    = "$HOME/Videos";
  };

  services.gvfs.enable = true;

  services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;
  services.mullvad-vpn = {
    enable = true;
    gui = { enable = true; };
  };

  system.stateVersion = "26.05";

}

