{ pkgs, inputs, lib, ... }:

{
  system.tools = {
    nixos-build-vms.enable = false;
    nixos-install.enable = false;
    nixos-enter.enable = false;
    nixos-generate-config.enable = false;
  };

  users.groups.throne.members = [ "kenzyss" ];
  security.wrappers.ThroneCore = {
     group = lib.mkForce "throne";
     permissions = "u=rx,g=x,o=";
  };

  programs = {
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
      tunMode.enable = true;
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

    fastfetch
    eza
    fd
    ripgrep
    btop

    wl-clipboard

    pi-coding-agent

    capitaine-cursors
  ];
}
