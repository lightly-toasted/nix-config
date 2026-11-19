{ inputs, config, ... }:
{
  imports = [
    inputs.nixvim.homeModules.nixvim
    inputs.nixcord.homeModules.nixcord
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
    inputs.sops-nix.homeManagerModules.sops
    inputs.niri-flake.homeModules.niri
    inputs.glide.homeModules.default
  ] ++ (
    let
      modulesPath = ../modules;
      cliModules = builtins.attrNames (builtins.readDir ( modulesPath + "/cli" ));
      graphicalModules = builtins.attrNames (builtins.readDir ( modulesPath + "/graphical" ));
    in
      map (module: modulesPath + "/cli/${module}") cliModules
      ++ map (module: modulesPath + "/graphical/${module}") graphicalModules
  );

  home = {
    username = "toast";
    homeDirectory = "/home/toast";
    stateVersion = "24.11";
  };

  sops.secrets = {
    "syncthing/nixos/key" = {};
    "syncthing/nixos/cert" = {};
  };
  services.syncthing = {
    key = config.sops.secrets."syncthing/nixos/key".path;
    cert = config.sops.secrets."syncthing/nixos/cert".path;
  };

  nixpkgs.config.allowUnfree = true;
  systemd.user.startServices = "sd-switch";
  programs.mouse-actions.enable = true;
}
