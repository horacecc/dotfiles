{ ... }:
{
  system.defaults.CustomUserPreferences."com.knollsoft.Rectangle" = {
    # Disable Sparkle auto-update checks and installs; version is pinned by dotfiles
    SUEnableAutomaticChecks = false;
    SUAutomaticallyUpdate = false;

    # Drag-to-snap is handled by macOS (modules/macos/windows.nix); Rectangle is keyboard-only
    windowSnapping = 2;

    # Animate window moves and resizes (experimental in Rectangle)
    experimentalWindowAnimations = true;

    # Cinnamon-style corners: a half action keeps the other axis,
    # so left half then top half gives the top-left quarter
    halvesPreserveOtherAxisSize = true;

    # Vim-style halves: Ctrl+Cmd+H/J/K/L
    # modifierFlags 1310720 = Control (262144) + Command (1048576)
    leftHalf = {
      keyCode = 4;
      modifierFlags = 1310720;
    }; # H
    bottomHalf = {
      keyCode = 38;
      modifierFlags = 1310720;
    }; # J
    topHalf = {
      keyCode = 40;
      modifierFlags = 1310720;
    }; # K
    rightHalf = {
      keyCode = 37;
      modifierFlags = 1310720;
    }; # L

    # Only the four halves above are used. Cleared shortcuts must be
    # an empty dict; a missing key falls back to Rectangle's default binding.
    bottomLeft = { };
    bottomRight = { };
    center = { };
    centerThird = { };
    centerTwoThirds = { };
    firstThird = { };
    firstTwoThirds = { };
    larger = { };
    lastThird = { };
    lastTwoThirds = { };
    maximize = { };
    maximizeHeight = { };
    moveUp = { };
    nextDisplay = { };
    previousDisplay = { };
    restore = { };
    secondFourth = { };
    smaller = { };
    thirdFourth = { };
    topCenterLeftEighth = { };
    topLeft = { };
    topLeftSixth = { };
    topLeftTwelfth = { };
    topRight = { };
  };
}
