{
  config,
  lib,
  pkgs,
  ...
}:
let
  home = config.home.homeDirectory;
  yubikey = import ../lib/yubikey.nix { inherit pkgs lib; };

  gitSigner = pkgs.writeShellScript "git-ssh-sign" ''
    export SSH_AUTH_SOCK="${yubikey.socketPath}"
    exec ${yubikey.sshKeygen} "$@"
  '';
in
{
  programs.git = {
    enable = true;
    settings = {
      user.name = "Hazel T";
      user.email = "hazel@hazie.uk";
      gpg.ssh.allowedSignersFile = "${home}/.ssh/allowed_signers";
    };
    signing = {
      key =
        if yubikey.useHybridKey then
          "${home}/.ssh/yk_hybrid.pub"
        else
          "${home}/.ssh/yk_p384.pub";
      format = "ssh";
      signer = "${gitSigner}";
      signByDefault = true;
    };
  };
  programs.btop = {
    enable = true;
  };

  programs.ripgrep = {
    enable = true;
  };

  programs.fd = {
    enable = true;
  };

  programs.jq = {
    enable = true;
  };
  programs.fastfetch = {
    enable = true;
  };

  programs.bat = {
    enable = true;
  };

  programs.gh = {
    enable = true;
  };

  programs.fzf = {
    enable = true;
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };

  home.packages = [
    pkgs.wget
    pkgs.opencode
    pkgs.nixd
    pkgs.nil
    pkgs.go

    # General dev tooling
    pkgs.dotnet-sdk
    pkgs.lazygit
    pkgs.lazydocker
    pkgs.docker-client
    pkgs.eza
    pkgs.dust
    pkgs.dua
    pkgs.hyperfine
    pkgs.just
    pkgs.tealdeer

    # Nix tooling
    pkgs.nix-output-monitor
    pkgs.nix-tree
    pkgs.nix-du
    pkgs.nvd
    pkgs.nix-inspect
    pkgs.statix
    pkgs.deadnix

    # Go tooling
    pkgs.gopls
    pkgs.gotools
    pkgs.golangci-lint

    # JS/TS tooling
    pkgs.nodejs
    pkgs.pnpm
    pkgs.prettier
    pkgs.eslint

    # Python tooling
    pkgs.python3
    pkgs.pipx

    # Rust tooling
    # rustup ships a rust-analyzer proxy, so don't also install pkgs.rust-analyzer
    # (it would conflict in buildEnv). Install via: rustup component add rust-analyzer
    pkgs.rustup
  ];
}
