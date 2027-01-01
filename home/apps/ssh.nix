{
  lib,
  pkgs,
  ...
}:
let
  yubikey = import ../lib/yubikey.nix { inherit pkgs lib; };
  p384 = "ecdsa-sha2-nistp384";
  mldsa = "ssh-mldsa87-p384";
  authAlgorithm = if yubikey.useHybridKey then mldsa else p384;
in {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    includes = [ "~/.colima/ssh_config" ];
    settings = {
      "*".IdentityAgent = yubikey.identityAgent;

      "github.com".PubkeyAcceptedAlgorithms = p384;
      "tangled.org".PubkeyAcceptedAlgorithms = authAlgorithm;
      "git.hazel.ts.net".PubkeyAcceptedAlgorithms = authAlgorithm;
    };
  };
}
