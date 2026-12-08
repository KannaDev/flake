{pkgs, ...}: {
  home.packages = with pkgs; [
    kdePackages.kate
    steam
    xivlauncher
    zed_editor
    vesktop
  ];
}
