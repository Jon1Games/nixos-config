{ pkgs, host, ... }:
{

    imports = [
      ./netbird.nix
    ];

  networking = {
    hostName = "${host}";
    networkmanager.enable = true;
    firewall = {
      enable = true;
      allowedTCPPorts = [
      ];
      allowedUDPPorts = [
      ];
    };
    networkmanager.plugins = with pkgs; [
      #networkmanager-sstp
    ];
  };

  environment.systemPackages = with pkgs; [
    networkmanagerapplet
    wireguard-tools
  ];
}
