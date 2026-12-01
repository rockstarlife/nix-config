#/etc/nixos/nix-config/flake.nix
{
  description = "my NixOS setup, kiss and declarative";

inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";  # ← важно! чтобы не дублировать nixpkgs
  };

    catppuccin.url = "github:catppuccin/nix";  # main — unstable, свежий
    catppuccin.inputs.nixpkgs.follows = "nixpkgs";  # твой stable 25.11
 
    helium-flake.url = "github:oxcl/nix-flake-helium-browser";
    helium-flake.inputs.nixpkgs.follows = "unstable";
};

outputs = { self, nixpkgs, unstable, home-manager, catppuccin, helium-flake, ... } @ inputs: let

    system = "x86_64-linux"; # прописываем архитектуру один раз.

    pkgs = import nixpkgs { # стабильная ветка суем ее в переменную pkgs.
      inherit system; # наша архитектура в переменной.
      config.allowUnfree = true; # даем доступ к проприетарным пакетам.
      config.permittedInsecurePackages = [ # for helium-flake
        "electron-41.10.6"
  ];
    };

    unstablePkgs = import unstable { # не стабильная ветка суем ее в переменную unstablePkgs.
      inherit system; # наша архитектура в переменной.
      config.allowUnfree = true; # доступ к проприетарным пакетам типо google-chrome
    };

    root = self.outPath;
  in {
    nixosConfigurations.nixmac = nixpkgs.lib.nixosSystem { # здесь мы начинаем строить систему. 
      inherit system; # передаём архитектуру в nixosSystem

      specialArgs = { 
        inherit unstablePkgs;
        inherit root;
        inherit inputs;
        inherit (inputs) helium-flake;
      };   # делаем unstablePkgs, root, inputs доступным во всех модулях как аргумент

      modules = [
        ./hosts/nixmac/default.nix # основной файл конфигурации машины
      ];
    };

    # standalone home-manager
    homeConfigurations.neo = home-manager.lib.homeManagerConfiguration {
      pkgs = pkgs;

      extraSpecialArgs = { 
        inherit unstablePkgs root inputs;
        };  # чтобы unstablePkgs был доступен

      modules = [
        ./home/neo/default.nix
        inputs.catppuccin.homeModules.catppuccin
      ];
    };
  };
}
