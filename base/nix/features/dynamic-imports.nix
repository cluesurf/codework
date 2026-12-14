# `import` accepts any runtime path expression and loads only the selected branch.
let
  formatValue =
    kind: x:
    let
      formatter =
        if kind == "json" then
          import ./json.nix
        else if kind == "yaml" then
          import ./yaml.nix
        else
          throw "unsupported format: ${kind}";
    in
    formatter.render x;
in
{
  inherit formatValue;
}
