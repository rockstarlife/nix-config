{ config, pkgs, ... }:

{

# ────────────────────── kernel ──────────────────────
  boot.kernelPackages = pkgs.linuxPackages_zen; # лучший варинат
  # boot.kernelPackages = pkgs.linuxPackages_latest;
  # boot.kernelPackages = pkgs.linuxPackages;
  # boot.kernelPackages = pkgs.linuxPackages_xanmod_latest; # быстрее чем zen, может лагать звук.

# ────────────────────── sound prior and users tasks prior ──────────────────────
security.rtkit.enable = true; # теперь звук в bluetooth устройствах не лагает.

  # ────────────────────── ZRAM ──────────────────────
  zramSwap.enable = true;
  zramSwap.memoryPercent = 50;

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    trusted-users = [ "root" "neo" ];
  };

  # nixpkgs.config.allowUnfree = true; # все таки нужен. для wifi driver.
  system.stateVersion = "25.11";

# ────────────────────── docs ──────────────────────
  # documentation.enable = false;
  
  documentation = {
    enable = true;
    man.enable = true;
    man.cache.enable = true;
    dev.enable = true;
    nixos.enable = true;
  };

# ────────────────────── login in greetd ──────────────────────
services.xserver.enable = true;
# services.displayManager.sddm.enable = true;
# services.displayManager.sddm.wayland.enable = true;

#new
# services.greetd = {
#   enable = true;
#   settings = {
#     default_session = {
#       command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --remember --cmd river";
#       user = "neo";
#     };
#   };
# };

services.greetd = {
  enable = true;
  settings = {
    default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd river";
      user = "greeter";
    };
  };
};

# ────────────────────── user ──────────────────────
  users.users.neo = {
    isNormalUser = true;
    extraGroups = [ "wheel" "video" "input" "networkmanager"];
  };
 
# ────────────────────── fish shell──────────────────────
  programs.fish.enable = true;
  users.defaultUserShell = pkgs.fish;

# ────────────────────── doas ──────────────────────
  security.doas.enable = true;
  security.doas.extraRules = [{
    users = [ "neo" ];
    keepEnv = true;
    persist = true;
    # as = "neo";  # это заставит doas работать от имени neo, а не root
  }];


# ────────────────────── localsend aridrop for linux ──────────────────────
programs.localsend.enable = true;

# # === Shadowsocks сервер ===
#   networking.firewall = {
#     allowedTCPPorts = [ 8443 ];
#     allowedUDPPorts = [ 8443 ];   # нужно для UDP-режима (рекомендую оставить)
#   };

# # ────────────────────── for nautilus for trash ──────────────────────
# services.gvfs.enable = true;


# ────────────────────── pkgs ──────────────────────
  environment.systemPackages = with pkgs; [
    git
    curl
    wget
    fastfetch
    btop
    lm_sensors
    neovim
    tree
    jq
    home-manager
    # for arch pkgs
    zstd
    gnutar
    # for openclaw
    nodejs_24
    gcc
    gnumake
    pkg-config
    pixman
    cairo
    pango
    libjpeg
    libpng
    giflib
    libwebp
    libexif
    libheif
    libjxl           # иногда нужно
    python3
    vips
    cmake
    unzip
    appimage-run
#omarchy
    bluetui # bluetooth tui
    wiremix
# some
    # qemu
    # OVMF
    # virt-viewer  ← закомментируй, если пока не нужен
    transmission_4-gtk # for torrent
    inkscape # for raslinovka
    # usb flash
    exfatprogs
    dosfstools
    parted
    ncdu #disk usage
    bemoji
    wl-clipboard
    pciutils
    wlr-randr
  ];

# ────────────────────── boot ──────────────────────
boot.loader = {
  grub = {
    enable = true;
    device = "nodev";
    efiSupport = true;
    efiInstallAsRemovable = true;       # ← важно для Mac, ставит в EFI/BOOT/BOOTX64.EFI
    useOSProber = false;
    configurationLimit = 10;
  };

  efi = {
    canTouchEfiVariables = false;
    efiSysMountPoint = "/boot";
  };
};


# imperative way!!!!
# system.activationScripts.copyGrubToAppleBoot = ''
#   cp -f /boot/EFI/NixOS-boot/grubx64.efi /boot/System/Library/CoreServices/boot.efi || true
#   echo "Copied GRUB to Apple boot.efi"
# '';

}
