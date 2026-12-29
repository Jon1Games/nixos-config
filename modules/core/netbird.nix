{ pkgs, host, username, ... }:

let
  secrets = import ../../secrets.nix;

in {
  services.netbird = {
    useRoutingFeatures = "client";

    clients.wt0 = {
      port = 51820;
      interface = "wt0";
      openFirewall = true;
      openInternalFirewall = false;
      hardened = true;
      ui.enable = true;

      login.enable = false;

      environment = {
        NB_ENABLE_PQ_MLKEM = "true";
        NB_PQ_MLKEM_STRICT = "false";
      };

      config = {
        ManagementURL = {
          Scheme = "https";
          Host = secrets.netbird_domain;
          Path = "";
        };

        BlockInbound = true;
        BlockLANAccess = true;

        DisableClientRoutes = false;
        DisableServerRoutes = true;

        DisableDNS = false;

        DisableNotifications = false;
        DisableUpdateSettings = false;
      };
    };
  };

  services.resolved.enable = true;

  users.users.${username}.extraGroups = [ "netbird-wt0" ];
}
