{ inputs, ... }:
let
  mkNeovim =
    {
      pkgs,
      modules ? [ ],
    }:
    (inputs.nvf.lib.neovimConfiguration {
      inherit pkgs;
      modules = [ ../../nvim ] ++ modules;
    }).neovim;
in
{
  flake.lib.mkNeovim = mkNeovim;

  perSystem =
    {
      pkgs,
      lib,
      self',
      ...
    }:
    {
      packages.default = mkNeovim { inherit pkgs; };

      apps.default = {
        type = "app";
        program = lib.getExe self'.packages.default;
      };
    };
}
