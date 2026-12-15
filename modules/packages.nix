{ pkgs, inputs, ... }:

{
  system.tools = {
    nixos-build-vms.enable = false;
    nixos-install.enable = false;
    nixos-enter.enable = false;
    nixos-generate-config.enable = false;
  };

  programs = {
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
    flatpak.enable = false;
    speechd.enable = false;
    printing.enable = false;
    avahi.enable = false;
    geoclue2.enable = false;
    samba.enable = false;
  };

  documentation = {
    enable = false;
    nixos.enable = false;
    doc.enable = false;
    info.enable = false;
    man.enable = false;
  };

  environment.defaultPackages = [ ];

  environment.systemPackages = with pkgs; [
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

    kitty
    keepassxc
    obs-studio

    fastfetch
    eza
    fd
    ripgrep
    zoxide
    yazi
    btop

    wl-clipboard

    git
    pi-coding-agent

    capitaine-cursors
  ];
}
