{ pkgs, lib }:
let
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
  darwinSocket = "/opt/homebrew/var/run/yubikey-agent.sock";
in {
  # POSIX shell expression; expanded by the signer script at runtime.
  socketPath =
    if isDarwin then
      darwinSocket
    else
      "\${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/yubikey-agent/yubikey-agent.sock";

  # OpenSSH expands env vars itself and errors if one is unset; NixOS sets SSH_AUTH_SOCK.
  identityAgent = if isDarwin then darwinSocket else "SSH_AUTH_SOCK";

  sshKeygen = if isDarwin then "/opt/homebrew/bin/ssh-keygen" else "${pkgs.openssh}/bin/ssh-keygen";

  useHybridKey = isDarwin || lib.versionAtLeast pkgs.openssh.version "10.7";
}
