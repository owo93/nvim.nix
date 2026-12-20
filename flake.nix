{
  description = "owo93's neovim flake";

  nixConfig = {
    extra-substituters = [
      "https://owo93.cachix.org"
    ];

    extra-trusted-public-keys = [
      "owo93.cachix.org-1:/McnqDzJw0Cz8u0sIvb7qJBF1bejJoaqAEHcAUFhxzM="
    ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    import-tree.url = "github:denful/import-tree";
    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      imports = [
        inputs.flake-parts.flakeModules.modules
        inputs.git-hooks.flakeModule
        inputs.treefmt-nix.flakeModule
        ./nix/modules
      ];
    };
}
