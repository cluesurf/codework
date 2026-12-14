# Nix enforces strict booleans in conditions (`if 1 then ...` fails at runtime).
let
  isReady = true;
  hasError = false;
  canRun = isReady && !hasError;
  failed = !isReady || hasError;
  ordered = false || (3 > 5);
  isBoolType = builtins.typeOf true == "bool";
in
assert canRun == true;
assert failed == false;
assert ordered == false;
assert isBoolType == true;
{
  inherit canRun failed ordered isBoolType;
}
