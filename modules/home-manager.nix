{ ... }: {
  home-manager.users.hazel.imports = [
    ../home/home.nix
  ];
}
