{ pkgs, ... }:

{
  nix = {
    channel.enable = false;
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
    optimise.automatic = true;
  };

  programs.nh = {
    enable = true;
    flake = "/etc/nixos";

    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep-since 14d --keep 5";
    };
  };

  environment.variables.NH_ASK = "1";

  environment.systemPackages = [
    (pkgs.writeShellScriptBin "nupd" ''
      sudo nix flake update --flake /etc/nixos "$@" &&
        nh os switch /etc/nixos --diff full --ask
    '')
  ];
}
