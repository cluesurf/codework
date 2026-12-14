% Inline `if ... then ... elseif ... else ... endif` yields a value directly.
function string: classify(int: temp) =
  let {
    string: tier =
      if temp >= 30 then "hot"
      elseif temp >= 15 then "mild"
      else "cold"
      endif;
  } in tier;

constraint assert(classify(32) == "hot", "expected hot");
constraint assert(classify(20) == "mild", "expected mild");
constraint assert(classify(5) == "cold", "expected cold");

solve satisfy;
output [
  "classify(32) = ", classify(32), "\n",
  "classify(20) = ", classify(20), "\n",
  "classify(5) = ", classify(5), "\n"
];
