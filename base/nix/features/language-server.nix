# Hover types and go-to-definition provided via the `nil` or `nixd` LSP server.
let
  greet = name: "Hello, ${name}!";
in
assert greet "Ada" == "Hello, Ada!";
{
  inherit greet;
  sample = greet "Ada";
}
