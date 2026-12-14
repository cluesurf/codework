# Format deterministically with the official formatter: nixfmt formatter.nix
let
  greet = name: "Hello, ${name}!";
in
assert greet "Ada" == "Hello, Ada!";
{
  inherit greet;
  message = greet "Ada";
}
