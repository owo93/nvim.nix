{ inputs, ... }:
let
  mkNeovim =
    pkgs:
    (inputs.nvf.lib.neovimConfiguration {
      inherit pkgs;
      modules = [ ../../nvim ];
    }).neovim;
in
{
  perSystem =
    {
      pkgs,
      lib,
      self',
      ...
    }:
    {
      packages.default = mkNeovim pkgs;

      apps.default = {
        type = "app";
        program = lib.getExe self'.packages.default;
      };
    };
}
