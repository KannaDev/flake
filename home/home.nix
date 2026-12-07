{ ... }:

{
  imports = [
    ./apps
    ./nix.nix
  ];

  home.username = "hazel";
  home.stateVersion = "25.05";

  # Move conflicting files (e.g. ~/.vscode/extensions) aside instead of
  # aborting activation.
  home.backupFileExtension = "hm-backup";

  programs.home-manager.enable = true;
}
