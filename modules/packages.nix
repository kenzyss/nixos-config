{ pkgs, inputs, ... }:

{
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
  };

  documentation = {
    enable = true;
    nixos.enable = false;
    doc.enable = false;
    info.enable = false;
    man.enable = true;
  };

  environment.defaultPackages = [];

  environment.systemPackages = with pkgs; [
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

    kitty
    keepassxc
    ayugram-desktop
    obs-studio

    fastfetch
    eza
    fd
    ripgrep
    zoxide
    yazi
    btop

    git
    codex

    capitaine-cursors
  ];
}
