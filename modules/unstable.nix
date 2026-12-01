{ config, unstablePkgs, ... }:

{
  environment.systemPackages = with unstablePkgs; [
    google-chrome
    chromium
    firefox
    telegram-desktop
    yt-dlp
    koodo-reader
    appflowy
    # anki-bin
  ];
}
