% Optional types (`opt string`) force explicit presence handling via `occurs` and `deopt`.
function opt string: find_city(string: code) =
  if code == "BKY" then "Berkeley" else <> endif;

function string: city_or_unknown(string: code) =
  let {
    opt string: found = find_city(code);
  } in if occurs(found) then deopt(found) else "unknown" endif;

constraint assert(city_or_unknown("BKY") == "Berkeley", "expected Berkeley");
constraint assert(city_or_unknown("ZZZ") == "unknown", "expected unknown");

solve satisfy;
output [
  "city_or_unknown(\"BKY\") = ", city_or_unknown("BKY"), "\n",
  "city_or_unknown(\"ZZZ\") = ", city_or_unknown("ZZZ"), "\n"
];
