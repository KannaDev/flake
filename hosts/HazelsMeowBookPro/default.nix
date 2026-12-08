{ pkgs, ... }: {
  imports = [
    ../../modules/dock.nix
    # ./finder.nix
  ];

  users.users.hazel.home = "/Users/hazel";
  system.primaryUser = "hazel";
  system.stateVersion = 6;
  nix-homebrew = {
    enable = true;
    user = "hazel";
  };

  homebrew = {
    enable = true;
    user = "hazel";
    onActivation.extraEnv.HOMEBREW_GIT_PATH = "${pkgs.git}/bin/git";
  };

  environment.variables.HOMEBREW_GIT_PATH = "${pkgs.git}/bin/git";

  home-manager.users.hazel.imports = [
    ({ config, ... }: {
      home.homeDirectory = "/Users/${config.home.username}";

      targets.darwin.linkApps.enable = false;
      targets.darwin.copyApps.enable = true;
    })
    ./apps.nix
  ];
}
