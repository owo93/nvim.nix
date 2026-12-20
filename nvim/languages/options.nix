_:
let
  enableLanguages = [
    "css"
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
    languages = {
      # enables the following features for all `<lang>.enable` languages
      enableFormat = true;
      enableTreesitter = true;
      enableExtraDiagnostics = false;
    }
    // builtins.listToAttrs (
      map (name: {
        inherit name;
        value.enable = true;
      }) enableLanguages
    );
  };
}
