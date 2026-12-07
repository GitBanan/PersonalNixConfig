{
  pkgs,
  config,
  lib,
  ...
}: {
  environment.systemPackages = with pkgs; [
    # All required packages for jellyfin
    jellyfin
    jellyfin-web
    jellyfin-ffmpeg

    # qbittorrent

    # cloudflared
    # zrok
  ];

  nixpkgs.config.permittedInsecurePackages = [
    #"aspnetcore-runtime-wrapped-6.0.36"
    #"aspnetcore-runtime-6.0.36"
    #"dotnet-sdk-wrapped-6.0.428"
    #"dotnet-sdk-6.0.428"
  ];

  users.users.arr = {
    group = "mediaserver";
    isSystemUser = true;
  };
  users.groups.mediaserver = {};

  services = {
    # Setup Arr stack
    sonarr = {
      enable = true;
      user = "arr";
      group = "mediaserver";
      openFirewall = true;
      dataDir = "/var/lib/sonarr";
    };

    radarr = {
      enable = true;
      user = "arr";
      group = "mediaserver";
      openFirewall = true;
      dataDir = "/var/lib/radarr";
    };

    prowlarr = {
      enable = true;
      openFirewall = true;
      dataDir = "/var/lib/prowlarrL";
    };

    flaresolverr = {
      enable = true;
      openFirewall = true;
      package = pkgs.unstable.flaresolverr;
    };

    bazarr = {
      enable = true;
      user = "arr";
      group = "mediaserver";
      openFirewall = true;
      dataDir = "/var/lib/bazarr";
    };

    lidarr = {
      enable = false;
      user = "arr";
      group = "mediaserver";
      openFirewall = true;
      dataDir = "/var/lib/lidarr";
    };

    recyclarr = {
      enable = false;
      user = "arr";
      group = "mediaserver";
      schedule = "daily";
      command = "sync";

      configuration = {

      };
    };

    # Setup qbittorrent module
    qbittorrent = {
      enable = true;
      user = "arr";
      group = "mediaserver";
      openFirewall = true;
      profileDir = "/var/lib/qBittorrent";
      webuiPort = 8080;

      serverConfig = {
        BitTorrent = {
          Session = {
            AlternativeGlobalDLSpeedLimit = 50;
            AlternativeGlobalUPSpeedLimit = 1;
            BandwidthSchedulerEnabled = false;
            DefaultSavePath = "/mnt/Backup_8TB/Media/Default";
            DisableAutoTMMByDefault = false;
            DisableAutoTMMTriggers = {
              CategorySavePathChanged = false;
              DefaultSavePathChanged = false;
            };
            GlobalDLSpeedLimit = 10000;
            GlobalUPSpeedLimit = 1000;
            IgnoreLimitsOnLAN = true;
            MaxActiveDownloads = 300;
            MaxActiveTorrents = 500;
            MaxActiveUploads = 100;
            QueueingSystemEnabled = true;
            TorrentContentLayout = "Subfolder";

            # GlobalMaxSeedingMinutes = 0;  # Modem issues on seeding
          };
        };
        Core.AutoDeleteAddedTorrentFile = "Never";
        LegalNotice.Accepted = true;
        Preferences = {
          General.Locale = "en";
          Scheduler = {
            end_time = "@Variant(\0\0\0\xf\0m\xdd\0)";
            start_time = "@Variant(\0\0\0\xf\x1\xee\x62\x80)";
          };
          WebUI = {
            Username = "admin";
            Password_PBKDF2 = "@ByteArray(qFEwkraPjUiRAGg/O+Mdzg==:tqu35bJc9Bx6YQ3WWrx9S+9dacnm/UQrJDWIpvC/+9klhaYlITKgheZbMxjQh4viiNmrsgTH3IwDle6QDKjiog==)";
          };
        };
        RSS = {
          AutoDownloader = {
            DownloadRepacks = true;
          };
        };
      };
    };

    # Setup Media server
    jellyfin = {
      enable = true;
      user = "jee";
      group = "mediaserver";
      # user = "jellyfin";
      openFirewall = true;
      configDir = "/home/jee/.config/jellyfin";
      dataDir = "/home/jee/.local/share/jellyfin";
      cacheDir = "/home/jee/.cache/jellyfin";
      # configDir = "/var/lib/jellyfin/config";
      # dataDir = "/var/lib/jellyfin";
      # cacheDir = "/var/cache/jellyfin";
    };

    # Setup jellyseerr
    seerr = {
      enable = true;
      port = 5055;
      openFirewall = true;
      configDir = "/var/lib/seerr";
    };
  };

  # Override "0700" perms set by packages
  systemd.tmpfiles.settings = {
    "10-radarr"."${config.services.radarr.dataDir}".d.mode = lib.mkForce "0755";
    "10-bazarr"."${config.services.bazarr.dataDir}".d.mode = lib.mkForce "0755";
    "10-prowlarr"."${config.services.prowlarr.dataDir}".d = {
      user = lib.mkForce "arr";
      group = lib.mkForce "mediaserver";
      mode = lib.mkForce "0755";
    };
#    "10-seerr"."${config.services.seerr.configDir}".d = {
#      user = "arr";
#      group = "mediaserver";
#      mode = lib.mkForce "0755";
#    };
  };

#  systemd.services.prowlarr.serviceConfig.StateDirectory = lib.mkForce "";

  # Override dynamic user setup in seerr
  systemd.services.seerr.serviceConfig = {
#    User = "arr";
#    Group = "mediaserver";
#    ProtectSystem = lib.mkForce "no";
    StateDirectory = lib.mkForce "seerr";
#    PrivateMounts = lib.mkForce false;
  };
#  systemd.services.seerr.unitConfig.RequiresMountsFor = lib.mkForce [];
  systemd.mounts = [{
    what = "/var/lib/seerrL";
    where = "/var/lib/private/seerr";
    options = "bind";
    wantedBy = [ "local-fs.target" ];
  }];

  # Start Zrok Cloudflare on boot
  systemd.services = {
    zrok-jellyfin = {
      description = "Zrok service for Jellyfin";
      enable = false;
      wantedBy = [ "multi-user.target" ]; # Starts on boot
      after = [ "jellyfin.service" ];

      serviceConfig = {
        Type = "simple";
        User = "jee";
        Restart = "always";
        ExecStart = "${pkgs.zrok}/bin/zrok share reserved jellyfinjeeserveraccess --headless";
      };
    };
  };
}
