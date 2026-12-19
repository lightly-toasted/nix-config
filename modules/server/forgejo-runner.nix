{ config, ... }:

{
  sops.secrets."forgejo_runner_token" = { };

  services.forgejo-runner.instances.default = {
    enable = true;
    runtimes.host = true;
    settings.runner.labels = [
      "ubuntu-latest:docker://node:22-bookworm"
      "ubuntu-22.04:docker://node:16-bullseye"
      "ubuntu-20.04:docker://node:16-bullseye"
      "ubuntu-18.04:docker://node:16-buster" 
    ];
    secrets.server.connections."forgejo".token_url = config.sops.secrets."forgejo_runner_token".path;
    settings.server.connections.forgejo = {
      url = "https://git.700457.xyz";
      uuid = "1d0f8e00-f09b-4a79-a8c5-0ffc0b49ec71";
    };
  };
}

