% Conditional expressions produce values directly without mutable temporaries.
function string: parity(int: n) =
  let {
    string: label = if n mod 2 == 0 then "even" else "odd" endif;
  } in label;

string: even_label = parity(4);
string: odd_label = parity(7);

constraint assert(even_label == "even" /\ odd_label == "odd", "unexpected parity");

solve satisfy;
output [
  "parity(4) = ", even_label, "\n",
  "parity(7) = ", odd_label, "\n"
];
