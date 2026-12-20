_:
let
  languages = [
    "css"
    "json"
    "json"
    "lua"
    "svelte"
    "tex"
    "toml"
    "tsx"
    "typescript"
    "yaml"
  ];
in
{
  vim = {
    lsp.enable = true;
    treesitter = {
      enable = true;
      fold = true;
      highlight.enable = true;
      indent.enable = true;
      addDefaultGrammars = true;
      autotagHtml = true;
    };

    languages = {
      enableFormat = true;
      enableTreesitter = true;
      enableExtraDiagnostics = true;
    }
    // builtins.listToAttrs (
      map (name: {
        inherit name;
        value.enable = true;
      }) languages
    );
  };
}
