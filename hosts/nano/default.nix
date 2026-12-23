# This is your system's configuration file.
# Use this to configure your system environment (it replaces /etc/nixos/configuration.nix)
{
  inputs,
  # outputs,
  # lib,
  # config,
  # pkgs,
  ...
}: {
  # You can import other NixOS modules here
  imports = [
    # Import modules from other flakes (such as nixos-hardware):
    inputs.hardware.nixosModules.common-cpu-intel
    inputs.hardware.nixosModules.common-gpu-intel
    inputs.hardware.nixosModules.common-pc-ssd

    # You can also split up your configuration and import pieces of it here:
    # ./users.nix

    # Import your generated (nixos-generate-config) hardware configuration
    ./hardware-configuration.nix

    ../common/global
    ../common/users/jee

    ../common/optional/chrony.nix
    ../common/optional/docker.nix
    ../common/optional/home-assistant-oci.nix
    ../common/optional/minecraft-server.nix
    ../common/optional/sync-full.nix
  ];

  networking = {
    # Set your hostname
    hostName = "nano";

    interfaces = {
      enp2s0 = {  # Middle port to router
        ipv4.addresses = [{
          address = "192.168.0.10";
          prefixLength = 24;
        }];
      };

      enp1s0 = {  # Corner port to camera switch
        ipv4.addresses = [{
          address = "192.168.20.10";
          prefixLength = 24;
        }];
      };
    };

    defaultGateway = {
      address = "192.168.0.1";
      interface = "enp2s0";
    };
  };

  services.syncthing.dataDir = "/mnt/hdd_1tb_internal/Sync";  # Defaut and base folder

  # environment.systemPackages = with pkgs; [];

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  system.stateVersion = "23.11";
}
