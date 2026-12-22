{ inputs, ... }:

{
  imports =
    [ 
      inputs.nix-flatpak.nixosModules.nix-flatpak
      inputs.sops-nix.nixosModules.sops
      inputs.lanzaboote.nixosModules.lanzaboote
    ] ++ (with inputs.nixos-hardware.nixosModules; [
      common-cpu-intel
      common-gpu-intel
      common-pc-laptop
      common-pc-laptop-ssd
    ]) ++ [
      ./modules/boot.nix
      ./modules/network.nix
      ./modules/users.nix
      ./modules/hardware.nix

      ../../modules/common
      ../../modules/hardware/bluetooth.nix
      ../../modules/programs/environment.nix
      ../../modules/programs/greetd.nix
      ../../modules/programs/niri.nix
      ../../modules/programs/thunar.nix
      ../../modules/programs/xfconf.nix
      ../../modules/programs/xserver.nix
      ../../modules/programs/nh.nix
      ../../modules/programs/nix-ld.nix
      ../../modules/programs/ssh.nix
      ../../modules/programs/ydotool.nix
      ../../modules/programs/zsh.nix
      ../../modules/programs/udisks2.nix
      ../../modules/programs/tailscale.nix
      ../../modules/programs/zerotierone.nix
      ../../modules/programs/flatpak.nix
      ../../modules/programs/kime.nix
      ../../modules/programs/sunshine.nix
      ../../modules/programs/swaylock.nix
      ../../modules/programs/steam.nix
      ../../modules/server/openssh.nix
      ../../modules/server/pufferpanel.nix
      ../../modules/server/caddy.nix
      ../../modules/server/docker.nix
      ../../modules/server/flatnotes.nix
      ../../modules/server/immich.nix
      ../../modules/server/snapserver.nix
      ../../modules/server/wallos.nix
      ../../modules/server/technitium-dns.nix
      ../../modules/server/restic-rest-server.nix
      ../../modules/server/gluetun.nix
      ../../modules/server/scrutiny.nix
      ../../modules/server/forgejo-runner.nix
      ../../modules/server/switchbot-server

      ./modules/services/caddy.nix
      ./modules/services/snapserver.nix
      ./modules/services/tlp.nix
      ./modules/services/immich.nix
      ./modules/services/restic-rest-server.nix
    ];

  services.logind.lidSwitch = "ignore";
  system.stateVersion = "25.11";
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
