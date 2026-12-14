% Compound conditional expressions close explicitly with `endif`.
function string: classify_sign(int: n) =
  if n > 0 then
    "positive"
  elseif n < 0 then
    "negative"
  else
    "zero"
  endif;

constraint assert(classify_sign(5) == "positive", "expected positive");
constraint assert(classify_sign(-2) == "negative", "expected negative");
constraint assert(classify_sign(0) == "zero", "expected zero");

solve satisfy;
output [
  "classify_sign(5) = ", classify_sign(5), "\n",
  "classify_sign(-2) = ", classify_sign(-2), "\n",
  "classify_sign(0) = ", classify_sign(0), "\n"
];
