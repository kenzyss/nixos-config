{ pkgs, inputs, ... }:

{
  programs = {
    fish.enable = true;

    throne = {
      enable = true;
      tunMode.enable = true;
    };
  };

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

    neovim
    git
    codex

    capitaine-cursors
  ];
}
