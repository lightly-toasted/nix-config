{ config, ... }:

{
  sops.secrets."syncthing/gui_password" = {};
  services.syncthing = {
    enable = true;
    guiAddress = "0.0.0.0:3006";
    guiCredentials = {
      username = "toast";
      passwordFile = config.sops.secrets."syncthing/gui_password".path;
    };
    settings = {
      devices = {
        nixos.id = "J3ITQPG-INYM46M-SUDUYHT-W3DGMIM-7CPZ4NF-PKFVVIG-JRFEZER-LJXD6QX";
        ideapad.id = "NXIFH23-6DHQHMD-2HE67EP-G44K3ZG-4DGOHDR-6YL5L5D-2WLWOLU-CFWQTQM";
        phone.id = "PX5LV33-CDPFWEN-NXTHDPO-3Q2W5XQ-BRJOMSN-EAWASYH-FET5ZAL-KXW5QQ3";
      };
      folders = {
        "/home/toast/workspace" = {
          devices = [ "nixos" "ideapad" ];
          id = "workspace";
        };
        "/data/KeePass" = {
          devices = [ "nixos" "ideapad" "phone" ];
          id = "keepass";
        };
      };
    };
  };
}
