# nvim.nix

![built with nix](https://img.shields.io/badge/-Built%20with%20Nix-darkslateblue)
![MIT License](https://img.shields.io/badge/license-MIT-blue)

```text
<─. (`─')_      (`─')  _     <─. (`─')  
   ╲( OO) )    _(nix ) (_)       ╲(OO )_ 
,──.╱ ,──╱,──.(_╱,─.╲ ,─(`─'),──.╱  ,─.)
│   ╲ │  │╲   ╲ ╱ (_╱ │ ( OO)│   `.'   │
│  . '│  │)╲   ╱   ╱  │  │  )│  │'.'│  │
│  │╲    │_ ╲     ╱_)(│  │_╱ │  │   │  │
│  │ ╲   │╲─'╲   ╱    │  │'─>│  │   │  │
`──'  `──'    `─'     `──'   `──'   `──'
```

## Usage

This Neovim derivation is meant to be used as-is. Try it first using:

```sh
nix run github:owo93/nvim.nix
```

1. Add the flake as an input:
   ```nix
   inputs = { 
       nvim = {
           url = "github:owo93/nvim.nix.git?ref=main";
           inputs.nixpkgs.follows = "nixpkgs";
       };
   };
   ```

2. Append the package to your preferred pacakges list (`home.packages` for
   Home-Manager):
   ```nix
   { inputs, pkgs, ... }: {
      environment.systemPackages = [
          inputs.nvim.packages.${pkgs.stdenv.hostPlatform.system}.default
          ...
      ];
   }
   ```

## Layout

```text
├── README.md
├── flake.lock
├── flake.nix
├── nix              # flake-parts modules (packaging, devshell, checks)
└── nvim             # nvf configuration modules
    ├── core         # options and global keymaps
    ├── editor       # editing, completion and navigation
    ├── languages    # per-language configuration
    ├── lsp          # LSP options
    ├── plugins      # additional plugins
    └── ui           # appearance and notifications
```
