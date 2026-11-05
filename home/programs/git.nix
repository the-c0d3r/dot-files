{
  config,
  pkgs,
  lib,
  ...
}:

{
  programs.git = {
    enable = true;
    settings.user.name = "the-c0d3r";
    settings.user.email = "4526565+the-c0d3r@users.noreply.github.com";
    settings.credential.helper = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin "osxkeychain";
    settings.core.autocrlf = false;
    settings.blame.ignoreRevsFile = ".git-blame-ignore-revs";
    settings.init.defaultBranch = "master";
    # work identities: includeIf blocks in the untracked ~/.gitconfig
    ignores = [
      ".idea"
      "**/.idea"
      "logs/*/"
      "logs/*.log"
      "logs/*.log.*"
      "__pycache__"
      "**/__pycache__"
      "env/"
      ".venv/"
      ".DS_Store"
      "**/.DS_Store"
      "**/.claude/settings.local.json"
    ];
  };
}
