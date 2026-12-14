# Evaluate with restricted sandbox boundaries:
# nix-instantiate --eval --restrict-eval -I ./config.json permission-sandboxing.nix
# Undeclared network fetches or paths outside allowed roots fail evaluation.
let
  loadAllowedConfig = path: builtins.fromJSON (builtins.readFile path);
  samplePolicy = {
    allowRead = [ "./config.json" ];
    allowNet = false;
  };
in
assert !samplePolicy.allowNet;
{
  inherit loadAllowedConfig samplePolicy;
}
