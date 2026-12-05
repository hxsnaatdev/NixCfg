{pkgs, ...}: {
  imports = [
    ./defaults/defaultPrefs.nix
    # Kanata/Karabiner conflict: keep this off until the keyboard setup is
    # ported and tested. The bundled kanata binary still exists in ~/.config.
    # ./kanata-launchd.nix
  ];
  nix.enable = true;
  nix.optimise.automatic = true;

  environment.systemPackages = with pkgs; [
    kanata
    betterdisplay
  ];

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnsupportedSystem = true;
  nixpkgs.hostPlatform = "aarch64-darwin";
  system.primaryUser = "ariz";

  sops = {
    defaultSopsFile = ../../secrets.yaml;
    defaultSopsFormat = "yaml";

    age.keyFile = "/Users/ariz/.config/sops/age/keys.txt";

    secrets."syncthing/guiPassword" = {
      owner = "ariz";
      mode = "0400";
    };
  };

  system.stateVersion = 6;
}
