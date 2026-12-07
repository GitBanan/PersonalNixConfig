{
  # pkgs,
  config,
  ...
}: {
  services.ludusavi = {
    enable = true;
    frequency = "daily";
    settings = {
      theme = "dark";
      release.check = false;
      language = "en-US";
      restore = {
        path = "${config.services.ludusavi.settings.backup.path}";
      };
      backup = {
        filter = {
          excludeStoreScreenshots = true;
          cloud = {
            exclude = true;
            epic = false;
            gog = false;
            origin = false;
            steam = true;
            uplay = false;
          };
        };
        retention = {
          full = 2;
          differential = 5;
        };
        format = {
          chosen = "zip";
          zip.compression = "zstd";
          compression = {
            deflate.level = 6;
            bzip2.level = 6;
            zstd.level = 10;
          };
        };

        ignoredGames = [
          "Barotrauma"
          "Buckshot Roulette"
          "Stick Fight: The Game"
          "Totally Accurate Battlegrounds"
        ];
      };

      customGames = [
        # Games
        {
          name = "Need for Speed: Most Wanted";
          files = [
            "<winDocuments>/NFS Most Wanted/<storeUserId>"
            "/home/jee/Games/Lutris/need-for-speed-most-wanted/Need For Speed Most Wanted Black Edition/SAVE"
          ];
          registry = [ "HKEY_LOCAL_MACHINE/SOFTWARE/WOW6432Node/EA Games/Need for Speed Most Wanted" ];
        }
        {
          name = "Mount & Blade: Warband";
          files = [
            "<home>/.mbwarband"
            "<home>/.mbwarband/Savegames"
            "<home>/Library/Application Support/MBWarband"
            "<home>/Library/Application Support/MBWarband/Savegames"
            "<winDocuments>/Mount&Blade Warband"
            "<winDocuments>/Mount&Blade Warband Savegames"
          ];
          installDir = [ "MountBlade Warband" ];
        }
        {
          name = "Barony";
          files = [
            "<base>/config"
            "<base>/savegames"
            "<base>/scores.dat"
            "<base>/scores_multiplayer.dat"
            "<home>/.barony/config"
            "<home>/.barony/savegames"
            "<home>/.barony/scores.dat"
            "<home>/.barony/scores_multiplayer.dat"
          ];
        }
        {
          name = "Chivalry 2";
          files = [
            "<winLocalAppData>/Chivalry 2/Saved/Config/WinGDK"
            "<winLocalAppData>/Chivalry 2/Saved/Config/WindowsNoEditor"
            "<winLocalAppData>/Packages/TripwireInteractiveLLC.Chivalry2_237dqjpew1r3m/SystemAppData/wgs"
          ];
        }
        {
          name = "While True: learn()";
          files = [
            "<base>/Saves"
            "<root>/userdata/<storeUserId>/619150/remote"
          ];
          registry = [ "HKEY_CURRENT_USER/Software/Luden.io/while True: learn()" ];
          installDir = [ "wtl" ];
        }
      ];
    };
  };
}
