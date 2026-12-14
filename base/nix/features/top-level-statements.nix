# Evaluate directly with: nix-instantiate --eval --strict top-level-statements.nix
let
  total = 6 * 7;
in
assert total == 42;
total
