{...}: {
  system.defaults.CustomUserPreferences."com.apple.dock"."show-recent-count" = 5;
  system.defaults.dock = {
    #autohide = true;
    #autohide-delay = 0.0;
    #orientation = "left";
    tilesize = 48;
    magnification = true;
    largesize = 80;
    mineffect = "scale";
    minimize-to-application = true;
    show-recents = true;
    mru-spaces = false;
    persistent-apps = [
      {app = "/Applications/Firefox.app";}
      {app = "/Applications/kitty.app";}
      {app = "/Applications/Discord.app";}
      {app = "/Applications/Signal.app";}
      {app = "/System/Applications/Messages.app";}
      {app = "/Applications/1Password.app";}
      {app = "/Applications/Spotify.app";}
      {app = "/Applications/Zed.app";}
      {app = "/Applications/Steam.app";}
    ];
  };
}
