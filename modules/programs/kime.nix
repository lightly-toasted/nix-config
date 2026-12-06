{
  # kime 3.2.0's kime-wayland loads libwayland-client at runtime; nixpkgs only wraps the candidate window
  nixpkgs.overlays = [
    (final: prev: {
      kime = prev.kime.overrideAttrs (old: {
        postFixup = (old.postFixup or "") + ''
          wrapProgram "$out/bin/kime-wayland" \
            --prefix LD_LIBRARY_PATH : "${prev.lib.makeLibraryPath [ final.wayland ]}"
        '';
      });
    })
  ];

  i18n = {
    defaultLocale = "en_US.UTF-8";
    inputMethod = {
      enable = true;
      type = "kime";
      kime.iconColor = "White";
    };
  };
}
