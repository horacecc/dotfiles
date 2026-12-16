{ ... }:
{
  system.defaults.CustomUserPreferences."com.knollsoft.Rectangle" = {
    # Disable Sparkle auto-update checks and installs; version is pinned by dotfiles
    SUEnableAutomaticChecks = false;
    SUAutomaticallyUpdate = false;

    # Drag-to-snap is handled by macOS (modules/macos/windows.nix); Rectangle is keyboard-only
    windowSnapping = 2;

    # Cinnamon-style corners: a half action keeps the other axis,
    # so left half then top half gives the top-left quarter
    halvesPreserveOtherAxisSize = true;

    # Option+1/2/3 = left half, maximize, right half
    # modifierFlags 524288 = Option
    leftHalf = {
      keyCode = 18; # 1
      modifierFlags = 524288;
    };
    maximize = {
      keyCode = 19; # 2
      modifierFlags = 524288;
    };
    rightHalf = {
      keyCode = 20; # 3
      modifierFlags = 524288;
    };

    # Ctrl+Cmd+K/J = top half, bottom half
    # modifierFlags 1310720 = Control (262144) + Command (1048576)
    topHalf = {
      keyCode = 40; # K
      modifierFlags = 1310720;
    };
    bottomHalf = {
      keyCode = 38; # J
      modifierFlags = 1310720;
    };

    # Only the shortcuts above are used. Cleared shortcuts must be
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
