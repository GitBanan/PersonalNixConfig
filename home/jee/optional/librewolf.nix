{
  # pkgs,
  # config,
  ...
}: {
  programs.librewolf = {
    enable = true;
    settings = {
      # Enable Firefox Sync
      "identity.fxaccounts.enabled" = true;

      # Use Librewolf to selectively enable webgl
      # "webgl.disabled" = false;
      "librewolf.webgl.prompt" = true;
      "privacy.resistFingerprinting" = true;
      "privacy.resistFingerprinting.letterboxing" = true;

      "privacy.clearOnShutdown.history" = false;
      "privacy.clearOnShutdown.cookies" = false;
      "network.cookie.lifetimePolicy" = 0;
    };
    policies = {
      ExtensionSettings = let
        moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
      in {
        "uBlock0@raymondhill.net" = {
          install_url = moz "ublock-origin";
          installation_mode = "force_installed";
        };
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          install_url = moz "bitwarden-password-manager";
          installation_mode = "force_installed";
        };
        "addon@darkreader.org" = {
          install_url = moz "darkreader";
          installation_mode = "force_installed";
        };
        "CanvasBlocker@kkapsner.de" = {
          install_url = moz "canvasblocker";
          installation_mode = "force_installed";
        };
      };
    };
  };
}
