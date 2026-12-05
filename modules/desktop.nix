{ ... }:

{
  programs.umbriel.enable = true;

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  security.rtkit.enable = true;

  services = {
    upower.enable = true;
    power-profiles-daemon.enable = true;

    pipewire = {
      enable = true;
      pulse.enable = true;

      alsa = {
        enable = true;
        support32Bit = true;
      };
    };
  };
}
