# UVCS client breaks on glibc >= 2.44
# Remove this pin once this gets fixed: https://discussions.unity.com/t/uvcs-on-linux-fails-to-find-any-workspace-files-when-used-on-a-system-with-glibc-2-44-arch-linux/1732563
{ pkgs, inputs, ... }:
let
  pinned = import inputs.nixpkgs-2605 {
    system = pkgs.stdenv.hostPlatform.system;
    config.allowUnfree = true;
  };
in
{
  home.packages = [ pinned.plasticscm-client-core ];
}
