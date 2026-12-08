{
  # pkgs,
  # config,
  ...
}: {
  services.chrony = {
    enable = true;
    extraConfig = ''
      allow 192.168.0.0/24
    '';
  };

  networking.firewall.allowedUDPPorts = [ 123 ];
}
