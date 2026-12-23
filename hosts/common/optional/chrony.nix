{
  # pkgs,
  # config,
  ...
}: {
  services.chrony = {
    enable = true;
    extraConfig = ''
      allow 192.168.20.0/24
    '';
  };

  networking.firewall.allowedUDPPorts = [ 123 ];
}
