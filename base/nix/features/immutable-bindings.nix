# Bindings in a Nix `let` block are immutable; redefining `port = 9090;`
# in the same block fails evaluation with: attribute 'port' already defined.
let
  port = 8080;
  nextPort = port + 1;
in
assert port == 8080;
assert nextPort == 8081;
{
  inherit port nextPort;
}
