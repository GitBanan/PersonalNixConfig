{
  # pkgs,
  # config,
  ...
}: {
  services.ludusavi = {
    settings = {
      roots = [
        {
          path = "~/.local/share/Steam";
          store = "steam";
        }
        {
          path = "~/.config/heroic";
          store = "heroic";
        }
        {
          path = "/mnt/980_Pro/Steam";
          store = "steam";
        }
        {
          path = "~/.local/share/lutris";
          store = "lutris";
        }
      ];

      restore = {
        ignoredGames = [
#           "Airships: Conquer the Skies"
#           "Assetto Corsa"
#           "Barony"
#           "Chivalry 2"
#           "Don't Starve Together"
#           "Lethal Company"
#           "Mount & Blade: Warband"
#           "Need for Speed: Most Wanted"
#           "Space Engineers"
#           "While True: learn()"
        ];
      };
    };
  };
}
