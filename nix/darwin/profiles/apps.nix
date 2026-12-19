{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.dotfiles.profiles.apps.enable = lib.mkEnableOption "essential apps for Macs";

  config = lib.mkIf config.dotfiles.profiles.apps.enable {
    # Manage Homebrew with nix-darwin. Mainly useful for managing casks and
    # App Store installations. Any formula or cask not specified in the config
    # would be automatically uninstalled by default.
    homebrew = {
      enable = lib.mkDefault true;
      onActivation = {
        autoUpdate = lib.mkDefault true;
        upgrade = lib.mkDefault true;
        cleanup = lib.mkDefault "uninstall";
      };
    };

    homebrew.casks = [
      "aquaskk"
      "firefox"
      "gimp"
      "inkscape"
      "iterm2"
      "krita"
      "netnewswire"
      "wireshark-app"
      "zotero"
    ];

    homebrew.masApps = {
      "uBlock Origin Lite" = 6745342698;

      # Preinstalled
      GarageBand = 682658836;
      iMovie = 408981434;
      Keynote = 361285480;
      Numbers = 361304891;
      Pages = 361309726;
    };

    environment.systemPackages = [ pkgs.mas ];
  };
}
