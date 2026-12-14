% MiniZinc provides zero clock, filesystem, or environment-variable I/O primitives.
array[1..2] of tuple(string, string): canonical_names = [
  (" Ada ", "ada"),
  (" Grace ", "grace")
];

function string: normalize_name(string: raw_name) =
  let {
    array[int] of string: matches =
      [entry.2 | entry in canonical_names where entry.1 == raw_name];
  } in if length(matches) > 0 then matches[1] else raw_name endif;

string: cleaned = normalize_name(" Ada ");
constraint assert(cleaned == "ada", "expected normalized name \"ada\"");

solve satisfy;
output [
  "normalize_name(\" Ada \") = ", cleaned, "\n"
];
