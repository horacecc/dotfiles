{ ... }:
{
  imports = [
    ./darwin-shared.nix
    ../modules/cli
    ../modules/colima
    ../modules/fish
    ../modules/ghostty
    ../modules/git
    ../modules/gnupg
    ../modules/hushlogin
    ../modules/macos
    ../modules/rectangle
    ../modules/terminal
    ../modules/tmux
    ../modules/xdg
  ];

  homebrew.casks = [
    "bruno"
    "ente"
    "firefox"
    "keepassxc"
    "libreoffice"
    "mullvad-browser"
    "mullvad-vpn"
    "obsidian"
    "portfolioperformance"
    "proton-drive"
    "proton-mail"
    "proton-pass"
    "rectangle"
    "thunderbird"
    "utm"
    "yubico-authenticator"
  ];
}
