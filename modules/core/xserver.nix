{ ... }:
{
  services = {
    xserver = {
      enable = true;
      xkb.layout = "de";
    };

    libinput = {
      enable = true;
    };
  };
  # To prevent getting stuck at shutdown
  systemd.settings.Manager.DefaultTimeoutStopSec = "10s";
}
