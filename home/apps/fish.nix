{...}: {
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      if test "$TERM" = "xterm-kitty"
          alias ssh "kitty +kitten ssh"
      end
        
      alias ls "eza --icons --group-directories-first"
      alias ll "eza --icons --group-directories-first --long"
      alias la "eza --icons --group-directories-first --long --all"

      export PATH="/Users/hazel/.local/bin:$PATH"
    '';
  };
}
