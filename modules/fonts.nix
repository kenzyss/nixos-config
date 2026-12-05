{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    (google-fonts.override {
      fonts = [
        "Google Sans Flex"
      ];
    })

    nunito
    ibm-plex

    maple-mono.NF
    nerd-fonts.googlesanscode
    nerd-fonts.blex-mono

    noto-fonts-color-emoji
  ];
}
