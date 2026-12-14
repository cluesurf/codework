let
  poem = ''
    first
      second
  '';
  nonEmptyLines = builtins.filter (x: builtins.isString x && x != "") (
    builtins.split "\n" poem
  );
in
assert nonEmptyLines == [ "first" "  second" ];
assert builtins.substring 0 5 poem == "first";
{
  inherit poem;
  lines = nonEmptyLines;
}
