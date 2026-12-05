{
  lib,
  inputs,
  ...
}: {
  imports = [
    ./dev/git.nix
    ./tty/shells/fish.nix
    ./tty/starship.nix
  ];
  home.username = "ariz";
  home.homeDirectory = lib.mkForce "/Users/ariz";
  home.stateVersion = "26.05";
  home.enableNixpkgsReleaseCheck = false;
  home.file.".hushlogin".text = "";
  /*
     home.package = {
    import = [
      inputs.eilmeldung.homeManagerModules.default
    ];
    programs.eilmeldung = {
      enable = true;
    };
  };
  */

  programs.home-manager.enable = true;
  programs.atuin = {
    enable = true;
    enableFishIntegration = true;
  };
}
