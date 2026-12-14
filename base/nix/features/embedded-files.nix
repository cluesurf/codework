# `builtins.readFile` bakes file contents directly into the evaluated derivation.
let
  trimNewlines =
    s:
    let
      matched = builtins.match "[ \t\n\r]*([^ \t\n\r].*[^ \t\n\r]|[^ \t\n\r])[ \t\n\r]*" s;
    in
    if matched == null then "" else builtins.head matched;
  readEmbeddedVersion = path: trimNewlines (builtins.readFile path);
  sampleVersion = trimNewlines "1.4.0\n";
in
assert sampleVersion == "1.4.0";
assert builtins.stringLength sampleVersion == 5;
{
  inherit readEmbeddedVersion sampleVersion;
  byteLength = builtins.stringLength sampleVersion;
}
