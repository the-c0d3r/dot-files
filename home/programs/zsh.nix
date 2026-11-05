{
  config,
  pkgs,
  lib,
  ...
}:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 999999999;
      save = 999999999;
      ignoreDups = true;
      ignoreSpace = true;
      expireDuplicatesFirst = true;
      share = false;
    };
    setOptions = [
      # ignore all the duplicated command consecutively
      "HIST_IGNORE_ALL_DUPS"
      # Do not display a line previously found
      "HIST_FIND_NO_DUPS"
      # Dont write duplicate entries in the history file
      "HIST_SAVE_NO_DUPS"
    ];
    shellAliases = {
      # system aliases
      l = "lsd -la";
      cat = "bat -p";
      ip = "ip --color=auto";

      # program aliases
      lg = "lazygit";

      # vim aliases
      v = "nvim";
      vi = "nvim";
      vim = "nvim";

      # tmux aliases
      tmls = "tmux ls";
      tmat = "tmux attach -t";
      tmns = "tmux new -s";
      tmkl = "tmux kill-session -t";

      # git aliases (g to grmc and glol kept from the oh-my-zsh git plugin; gcm is a function below)
      g = "git";
      gb = "git branch";
      gco = "git checkout";
      gcmsg = "git commit --message";
      gl = "git pull";
      grmc = "git rm --cached";
      glol = "git log --graph --pretty='%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset'";
      gs = "git status";
      ga = "git add";
      gdh = "git diff HEAD"; # see what's the uncommited changes
      gdhp = "git diff HEAD^"; # see what's the previous commit changes
      gdm = "git diff master";
      gp = "git push";
      gcan = "git commit --amend --no-edit";
      gamd = "git commit --amend";
    }
    // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
      # macOS-specific aliases
      hidedesktop = "defaults write com.apple.finder CreateDesktop false && killall Finder";
      unhidedesktop = "defaults write com.apple.finder CreateDesktop true && killall Finder";
    };

    oh-my-zsh = {
      enable = true;
      # skip compaudit's permission scan of completion dirs (Nix store paths are read-only)
      extraConfig = "ZSH_DISABLE_COMPFIX=true";
      plugins = [
        "sudo"
        "vi-mode"
        "autojump"
        "colored-man-pages"
      ];
    };

    initContent = ''
      # disable the omz magic paste
      DISABLE_MAGIC_FUNCTIONS=true
      # disable the autosuggest until first keystroke
      ZSH_AUTOSUGGEST_MANUAL_REBIND=1

      # === Extra files to be sourced

      function wsyncd() {
          usage="Usage: wsyncd dirname sshpath"
          if [ -z "$1" ] && [ -z "$2" ]; then
              echo "$usage"
              return
          fi

          dirname="$1"
          sshpath="$2"

          fswatch -o "$dirname" -e ".venv" -e "*venv" | while read f; do rsync --exclude=".venv" --exclude="venv" -av "$dirname/" "$sshpath/"; done;
      }

      # check out main, or master if the repo has no main
      function gcm() {
          if git show-ref -q --verify refs/heads/main; then git checkout main; else git checkout master; fi
      }

      function lineprof() {
          if [  -z "$1" ]; then
              echo "Usage: lineprof test.py"
          else
              kernprof -l "$1" && python -m line_profiler "$1.lprof"
          fi;
      }

      # Explicitly bind Ctrl-R to Atuin, in case vi-mode overwrites it
      bindkey '^r' atuin-search


      # Platform-specific configs
      ${lib.optionalString pkgs.stdenv.hostPlatform.isLinux ''
        # Set keyboard key repeat speed (delay=300ms, rate=15 repeats/sec)
        [ -x "$(command -v xset)" ] && xset r rate 300 15
      ''}
    '';
  };
}
