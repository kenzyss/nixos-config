{ pkgs, ... }:

{
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      extra-substituters = [
        "https://noctalia.cachix.org"
      ];

      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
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
        nh os switch /etc/nixos -H default --diff full --ask
    '')
  ];
}
