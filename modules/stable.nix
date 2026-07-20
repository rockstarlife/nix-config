{ config, pkgs, ... }:

{
# ────────────────────── stable pkgs ──────────────────────
  environment.systemPackages = with pkgs; [
  inkscape
  ];
}
