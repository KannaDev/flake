{pkgs, ...}: {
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
    casks = [
      "1password"
      "cyberduck"
      "discord"
      "firefox"
      "google-chrome"
      "itsytv"
      "kitty"
      "pgadmin4"
      "raspberry-pi-imager"
      "raycast"
      "signal"
      "spotify"
      "steam"
      "tailscale-app"
      "transmission"
      "vscodium"
      "xiv-on-mac"
      "zed"
    ];
    brews = [
      "openssh"
      "ykman"
      {
        name = "yubikey-agent";
        start_service = true;
      }
    ];
  };

  environment.variables.HOMEBREW_GIT_PATH = "${pkgs.git}/bin/git";

  home-manager.users.hazel.imports = [
    ({config, ...}: {
      home.homeDirectory = "/Users/${config.home.username}";
    })
  ];
}
