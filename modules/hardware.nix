{ config, pkgs, ... }:

{
# # ────────────────────── old version wifi driver for macbook air ──────────────────────
#   boot.extraModulePackages = with config.boot.kernelPackages; [ broadcom_sta ];
#   boot.blacklistedKernelModules = [ "b43" "b43legacy" "ssb" "bcma" "brcmfmac" "brcmsmac" "brcm80211" ];
#
#   nixpkgs.config.permittedInsecurePackages = [
#     "broadcom-sta-6.30.223.271-59-7.1.4"  # если ругается — подставь точное имя из ошибки broadcom-sta-6.30.223.271-59-6.18.8
#   ];
# # for skip "NIXPKGS_ALLOW_INSECURE=1"
# # sudo NIXPKGS_ALLOW_INSECURE=1 nixos-rebuild switch --flake /etc/nixos/nix-config#nixmac --impure


  # # ────────────────────── wifi for MacBook Air BCM4360 ──────────────────────
  # hardware.enableAllFirmware = true;
  #
  # boot = {
  #   kernelModules = [ "brcmfmac" ];
  #
  #   extraModulePackages = [ ];
  #
  #   blacklistedKernelModules = [ "wl" "b43" "b43legacy" "ssb" "bcma" ];
  #
  #   initrd.kernelModules = [ "brcmfmac" ];
  #
  #   # Жёсткий запрет bcma
  #   extraModprobeConfig = ''
  #     blacklist bcma
  #     blacklist ssb
  #     blacklist wl
  #     options brcmfmac feature_disable=0x82000 debug=0
  #   '';
  #
  #   kernelParams = [
  #     "brcmfmac.feature_disable=0x82000"
  #     "modprobe.blacklist=bcma,ssb,wl"
  #   ];
  # };
  #
# # ────────────────────── pls work on GPU ──────────────────────
#   hardware.graphics = {
#   enable = true;
#   extraPackages = with pkgs; [
#     intel-media-driver   # основной для твоей HD 6000 (Broadwell)
#     mesa                 # на всякий
#     # intel-vaapi-driver # можно добавить, если iHD не встанет
#   ];
# };

environment.sessionVariables = {
  LIBVA_DRIVER_NAME = "iHD";
  LIBVA_DRIVERS_PATH = "/run/opengl-driver/lib/dri";
};
# ────────────────────── bluetooth ──────────────────────
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

# ────────────────────── networkmanager ──────────────────────
  networking.networkmanager.enable = true;
}
