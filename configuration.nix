{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  boot.initrd.luks.devices."luks-43bebd8b-41d5-4db7-95af-d5b8b2ea11e2".allowDiscards = true;

  boot = {
    bcache.enable = false;
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 10;
        bootCounting.enable = true;
      };

      efi.canTouchEfiVariables = true;
    };

    kernelPackages = pkgs.linuxPackages_latest;
  };

  zramSwap.enable = true;

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
    modemmanager.enable = false;
    proxy.default = "http://127.0.0.1:35079";
  };

  time.timeZone = "Europe/Moscow";

  i18n = {
    defaultLocale = "en_US.UTF-8";

    extraLocaleSettings = {
      LC_ADDRESS = "ru_RU.UTF-8";
      LC_IDENTIFICATION = "ru_RU.UTF-8";
      LC_MEASUREMENT = "ru_RU.UTF-8";
      LC_MONETARY = "ru_RU.UTF-8";
      LC_NAME = "ru_RU.UTF-8";
      LC_NUMERIC = "ru_RU.UTF-8";
      LC_PAPER = "ru_RU.UTF-8";
      LC_TELEPHONE = "ru_RU.UTF-8";
      LC_TIME = "ru_RU.UTF-8";
    };
  };

  services.xserver.xkb = {
     layout = "us,ru";
     options = "grp:alt_shift_toggle";
   };
   console.useXkbConfig = true;

  users.users."kenzyss" = {
    isNormalUser = true;
    shell = pkgs.fish;

    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  nixpkgs.config.allowUnfree = true;

  services.getty = {
    autologinUser = "kenzyss";
    autologinOnce = true;
  };
  programs.ssh.startAgent = true;

  programs.bash.loginShellInit = ''
    	if [[ $- == *i* ]] &&
       		[[ "$(tty)" == "/dev/tty1" ]] &&
       		[[ -z "$WAYLAND_DISPLAY" ]] &&
       		[[ -z "$DISPLAY" ]]; then
      		exec start-umbriel
    	fi
  '';

  programs.fish.loginShellInit = ''
    	if status is-interactive
      		and test (tty) = /dev/tty1
      		and test -z "$WAYLAND_DISPLAY"
      		and test -z "$DISPLAY"
        		exec start-umbriel
    	end
  '';

  system.stateVersion = "26.11";
}
