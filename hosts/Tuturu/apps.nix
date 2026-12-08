{pkgs, ...}: {
  home.packages = with pkgs; [
    kdePackages.kate
    steam
    xivlauncher
    zed-editor
    vesktop
  ];
}
