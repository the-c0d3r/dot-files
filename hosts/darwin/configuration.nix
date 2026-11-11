{
  pkgs,
  lib,
  username,
  ...
}:

{
  imports = [
    ./yabai.nix
    ./skhd.nix
    ./jankyborders.nix
  ];

  nix.enable = false; # Determinate manages Nix daemon and settings (flake.nix)

  # Scheduled GC (weekly, Sunday 3am) - separate from nix module since Determinate manages Nix
  launchd.daemons.nix-gc = {
    serviceConfig = {
      ProgramArguments = [
        "/nix/var/nix/profiles/default/bin/nix-collect-garbage"
        "--delete-older-than"
        "30d"
      ];
      StartCalendarInterval = [
        {
          Weekday = 0;
          Hour = 3;
          Minute = 0;
        }
      ];
      StandardOutPath = "/var/log/nix-gc.log";
      StandardErrorPath = "/var/log/nix-gc.err";
    };
  };

  # Create /etc/zshrc that loads the nix-darwin environment.
  programs.zsh = {
    enable = true;
    # skip the system zshrc's duplicate setup: oh-my-zsh runs compinit, starship sets the prompt
    enableCompletion = false;
    enableBashCompletion = false;
    promptInit = "";
  };

  # Homebrew on PATH after the Nix profiles so Nix copies win; static, no `brew shellenv` eval
  environment.systemPath = lib.mkOrder 1100 [
    "/opt/homebrew/bin"
    "/opt/homebrew/sbin"
  ];

  # Tailscale daemon (open-source tailscaled) as a launchd service
  services.tailscale.enable = true;

  # Self-updating apps as Homebrew casks; Linux gets obsidian from Nix.
  # cleanup stays "none": installs not listed here are left alone.
  homebrew = {
    enable = true;
    casks = [
      "obsidian" # notes
      "raycast" # spotlight replacement
      "itsycal" # menubar calendar
      "slack" # chat
      "mos" # smooth scroll + reverse direction
      "shortcat" # shortcut everything
      "dozer" # menubar manager
    ];
  };

  # Set your time zone.
  time.timeZone = "Asia/Singapore";

  users.users.${username} = {
    name = username;
    home = "/Users/${username}";
    shell = pkgs.zsh;
  };

  # macOS System Settings
  system = {
    # Used for backwards compatibility, please read the changelog before changing.
    stateVersion = "4";
    primaryUser = username;

    defaults = {
      controlcenter.BatteryShowPercentage = true;

      dock = {
        autohide = false;
        orientation = "left";
        show-recents = false; # don't show recent apps
        static-only = false; # show only running apps
        expose-group-apps = true; # group windows by app in Mission Control
        minimize-to-application = true; # minimize into app icon
        mru-spaces = false; # don't reorder Spaces based on recent use

        wvous-tl-corner = 2; # top-left - Mission Control
        wvous-tr-corner = 1; # top-right - Disabled
        wvous-bl-corner = 13; # bottom-left - Lock Screen
        wvous-br-corner = 4; # bottom-right - Desktop
      };

      finder = {
        AppleShowAllExtensions = true; # Shows file extensions
        AppleShowAllFiles = true; # Show hidden files
        FXPreferredViewStyle = "Nlsv"; # List View default
        ShowStatusBar = true; # Show status bar
        _FXShowPosixPathInTitle = true; # Shows path in title
        _FXSortFoldersFirst = true; # Sort folders first
      };

      menuExtraClock = {
        ShowAMPM = false;
        ShowDate = 2; # Never
        ShowSeconds = true;
      };

      NSGlobalDomain = {
        ApplePressAndHoldEnabled = false; # Disable press-and-hold for accents (better for vim)
        AppleShowAllExtensions = true; # Show file extensions globally
        InitialKeyRepeat = 25; # Initial key repeat delay
        KeyRepeat = 2; # Key repeat rate
        AppleMeasurementUnits = "Centimeters"; # Metric units
        AppleMetricUnits = 1;
        AppleTemperatureUnit = "Celsius"; # Metric temperature
        NSAutomaticCapitalizationEnabled = false; # Disable autocapitalization
        NSAutomaticDashSubstitutionEnabled = false; # Disable autodashes
        NSAutomaticPeriodSubstitutionEnabled = false; # Disable autoperiods
        NSAutomaticQuoteSubstitutionEnabled = false; # Disable autoquotes
        NSAutomaticSpellingCorrectionEnabled = false; # Disable spellchecking
      };

      CustomUserPreferences = {
        "com.apple.desktopservices" = {
          # Avoid creating .DS_Store files on network or USB volumes
          DSDontWriteNetworkStores = true;
          DSDontWriteUSBStores = true;
        };
      };

      trackpad = {
        Clicking = true; # Clicking enabled
        TrackpadThreeFingerDrag = true; # Three-finger drag enabled
        TrackpadRightClick = true; # enable two finger right click
      };
    };
    keyboard = {
      enableKeyMapping = true;
      remapCapsLockToEscape = true; # Remap Caps Lock to Escape
    };
  };

}
