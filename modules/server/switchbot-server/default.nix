{ config, pkgs, ... }:

let
  switchbot-server = pkgs.writers.writePython3Bin "switchbot-server" {
    libraries = [ pkgs.python3Packages.bleak ];
  } (builtins.readFile ./server.py);
in
{
  imports = [ ../../hardware/bluetooth.nix ];

  sops.secrets."switchbot_server/mac" = { };
  sops.secrets."switchbot_server/token" = { };

  systemd.services.switchbot-server = {
    description = "SwitchBot BLE HTTP Server";
    after = [ "network.target" "bluetooth.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      DynamicUser = true;
      LoadCredential = [
        "switchbot_mac:${config.sops.secrets."switchbot_server/mac".path}"
        "switchbot_token:${config.sops.secrets."switchbot_server/token".path}"
      ];
      ExecStart = "${switchbot-server}/bin/switchbot-server";
      Restart = "always";
      RestartSec = "5s";
    };
  };
}
