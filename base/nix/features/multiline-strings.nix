let
  address = ''
    Line 1
    Line 2
  '';
  lines = builtins.filter (x: builtins.isString x && x != "") (
    builtins.split "\n" address
  );
in
assert builtins.length lines == 2;
assert builtins.elemAt lines 0 == "Line 1";
assert builtins.elemAt lines 1 == "Line 2";
{
  inherit address lines;
  lineCount = builtins.length lines;
}
