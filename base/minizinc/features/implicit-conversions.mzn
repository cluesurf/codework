% MiniZinc implicitly widens bool -> int -> float, par -> var, and T -> opt T.
type Meters = float;

function string: walk_distance(Meters: distance) =
  show(round(distance)) ++ "m";

% Plain int `5` implicitly coerces to `float` (`Meters`) during type checking.
string: short_walk = walk_distance(5);
string: long_walk = walk_distance(12.0);

constraint assert(short_walk == "5m" /\ long_walk == "12m", "coercion check failed");

solve satisfy;
output [
  "walk_distance(5) = ", short_walk, "\n",
  "walk_distance(12.0) = ", long_walk, "\n"
];
