_: {
  vim.languages.nix = {
    enable = true;
    lsp.enable = true;
    lsp.servers = [ "nixd" ];
    format.type = [ "nixfmt" ];
    extraDiagnostics.types = [ "deadnix" ];
  };

  vim.lsp.servers.nixd.settings.nixd.options.nvf.expr = ''
    let
      flake = builtins.getFlake (toString ./.);
      nvf = flake.inputs.nvf or flake.inputs.nvim.inputs.nvf;
    in
    (nvf.lib.neovimConfiguration {
      pkgs = nvf.inputs.nixpkgs.legacyPackages.''${builtins.currentSystem};
      modules = [];
    }).options
  '';
}
