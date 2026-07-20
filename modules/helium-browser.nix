{ config, pkgs, unstablePkgs, helium-flake, ... }:

{
  environment.systemPackages = with pkgs; [
    helium          # теперь доступен как обычный пакет
    # ... твои остальные пакеты
  ];
}
