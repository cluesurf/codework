# Interpret directly from source with zero build artifacts:
# nix-instantiate --eval --strict source-interpretation.nix
let
  greeting = "Hello, Ada!";
in
assert greeting == "Hello, Ada!";
greeting
