{ config, ... }:

{
  sops.secrets."scrutiny_notify_url" = {};

  systemd.services.scrutiny.serviceConfig.LoadCredential = [
    "notify_url:${config.sops.secrets."scrutiny_notify_url".path}"
  ];

  services.scrutiny = {
    enable = true;
    settings = {
      web.listen = {
        port = 3008;
        host = "127.0.0.1";
      };
      notify.urls = [
        { _secret = "/run/credentials/scrutiny.service/notify_url"; }
      ];
    };
    collector = {
      enable = true;
      schedule = "hourly";
      settings.api.endpoint = "http://localhost:3008";
    };
  };
}
