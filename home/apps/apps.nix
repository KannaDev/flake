{
  lib,
  pkgs,
  ...
}: {
  home.packages =
    [
      pkgs.nixfmt
      pkgs.sops
    ]
    ++ lib.optionals (!pkgs.stdenv.hostPlatform.isDarwin) [
      pkgs.discord
      pkgs.spotify
      pkgs.signal-desktop
    ];
}
