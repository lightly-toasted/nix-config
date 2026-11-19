{ config, ... }:

{
  home.file.".config/glide/glide.ts".source = ./glide.ts;
  programs.glide-browser = {
    enable = true;
    nativeMessagingHosts = [ config.programs.keepassxc.package ];
    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableFirefoxAccounts = true;
      OfferToSaveLogins = false;
      PasswordManagerEnabled = false;
      ExtensionSettings =  let
        moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
      in {
        # KeePassXC-Browser
        "keepassxc-browser@keepassxc.org" = {
          install_url = moz "keepassxc-browser";
          installation_mode = "normal_installed";
        };
        # uBlock Origin
        "uBlock0@raymondhill.net" = {
          install_url = moz "ublock-origin";
          installation_mode = "normal_installed";
        };
        # RoGold
        "{048bba8c-c62d-4967-963d-d663cae75d3f}" = {
          install_url = moz "rogold";
          installation_mode = "normal_installed";
        };
        # RoSeal
        "{f4f4223a-ff30-4961-b9c0-6a71b7a32aaf}" = {
          install_url = moz "roseal";
          installation_mode = "normal_installed";
        };
        # Raindrop.io
        "jid0-adyhmvsP91nUO8pRv0Mn2VKeB84@jetpack" = {
          install_url = moz "raindropio";
          installation_mode = "normal_installed";
        };
      };
    };
  };
}
