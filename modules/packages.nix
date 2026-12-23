{ config, pkgs, inputs, lib, ... }:

{
  system.tools = {
    nixos-build-vms.enable = false;
    nixos-install.enable = false;
    nixos-enter.enable = false;
    nixos-generate-config.enable = false;
  };

  users.users.throne = {
     isSystemUser = true;
     group = "throne";
     home = "/var/lib/throne";
     createHome = false;
   };
   users.groups.throne = { };

   systemd.services.throne = {
     description = "Throne (headless)";
     documentation = [ "https://throneproj.github.io/headless/" ];

     # wantedBy = [ "multi-user.target" ];

     wants = [ "network-online.target" ];
     after = [ "network-online.target" "time-sync.target" ];

     path = [ config.system.path ];
     environment.HOME = "/var/lib/throne";
     unitConfig.StartLimitIntervalSec = 0;

     serviceConfig = {
       Type = "notify";
       NotifyAccess = "main";
       ExecStart = "${config.programs.throne.package}/bin/Throne --headless --data-dir=/var/lib/throne";

       User = "throne";
       Group = "throne";

       StateDirectory = "throne";
       StateDirectoryMode = "0700";
       UMask = "0077";

       AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_RAW CAP_NET_BIND_SERVICE";
       CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_RAW CAP_NET_BIND_SERVICE";

       Restart = "on-failure";
       RestartSec = 3;
       RestartForceExitStatus = "75";
       RestartPreventExitStatus = "3 64 78";
       KillMode = "mixed";
       TimeoutStartSec = "90s";
       TimeoutStopSec = "45s";
       WatchdogSec = "60s";
     };
  };

  programs = {

    steam = {
      enable = true;
    };
    git.enable = true;
    obs-studio.enable = true;

    yazi = {
     enable = true;

     package = lib.makeOverridable (args: pkgs.yazi.override (args // {
       settings = lib.filterAttrs (_: section: section != { }) (args.settings or { });
     })) { };
    };

    zoxide.enable = true;
    neovim = {
      enable = true;
      defaultEditor = true;
    };

    fish.enable = true;

    throne = {
      enable = true;
      tunMode.enable = false;
    };

    nano.enable = false;
  };

  services = {
    speechd.enable = false;
  };

  documentation = {
    enable = false;
    nixos.enable = false;
    doc.enable = false;
    info.enable = false;
    man = {
       enable = false;
       cache.enable = false;
     };
  };

  environment.defaultPackages = [ ];

  environment.systemPackages = with pkgs; [
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

    kitty
    keepassxc

    thronectl

    fastfetch
    eza
    fd
    ripgrep
    btop

    python3
    jq
    curl

    wl-clipboard

    pi-coding-agent

    capitaine-cursors
  ];
}
