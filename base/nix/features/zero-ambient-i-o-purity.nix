# Pure Nix evaluation provides no clock, environment, or ambient I/O primitives.
let
  upper = [ "A" "B" "C" "D" "E" "F" "G" "H" "I" "J" "K" "L" "M" "N" "O" "P" "Q" "R" "S" "T" "U" "V" "W" "X" "Y" "Z" ];
  lower = [ "a" "b" "c" "d" "e" "f" "g" "h" "i" "j" "k" "l" "m" "n" "o" "p" "q" "r" "s" "t" "u" "v" "w" "x" "y" "z" ];
  trim =
    s:
    let
      matched = builtins.match "[ \t\n\r]*([^ \t\n\r].*[^ \t\n\r]|[^ \t\n\r])[ \t\n\r]*" s;
    in
    if matched == null then "" else builtins.head matched;
  normalizeName = s: builtins.replaceStrings upper lower (trim s);
in
assert normalizeName " Ada " == "ada";
{
  inherit normalizeName;
  normalized = normalizeName " Ada ";
}
