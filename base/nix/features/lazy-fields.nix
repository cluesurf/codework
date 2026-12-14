# Attribute values in Nix are lazy thunks evaluated on first access and cached.
let
  report = {
    summary = builtins.trace "computed summary once" "total=42";
    unused = throw "unused lazy field is never evaluated";
  };
  firstRead = report.summary;
  secondRead = report.summary;
in
assert firstRead == "total=42";
assert secondRead == "total=42";
{
  inherit firstRead secondRead;
}
