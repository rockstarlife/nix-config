
{ config, pkgs, unstablePkgs, inputs, helium-flake, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/core.nix
    ../../modules/hardware.nix
    ../../modules/fonts.nix
    ../../modules/river.nix
    ../../modules/unstable.nix
    ../../modules/block-list.nix
    ../../modules/input-method.nix
    ../../modules/languages.nix
    ../../modules/helium-browser.nix
    # ../../modules/stable.nix
  ];

  nixpkgs.config.allowUnfree = true;

  networking.hostName = "nixmac";
  time.timeZone = "Europe/Moscow";
  i18n.defaultLocale = "en_US.UTF-8";

  system.stateVersion = "25.11";

  # Overlay только в одном месте
    nixpkgs.overlays = [
      inputs.helium-flake.overlays.default
    ];
}
