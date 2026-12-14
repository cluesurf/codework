# Interactive REPL session (`nix repl`):
# nix-repl> x = 21
# nix-repl> x * 2
# 42
let
  x = 21;
  result = x * 2;
in
assert result == 42;
result
