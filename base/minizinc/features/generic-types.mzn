% Compile-time type variables (`$T`) parameterize polymorphic functions across types.
function $T: first_or_default(array[int] of $T: items, $T: fallback) =
  if length(items) > 0 then items[min(index_set(items))] else fallback endif;

array[int] of int: scores = [10, 20];
array[1..0] of string: empty_labels = [];

int: first_score = first_or_default(scores, 0);
string: first_label = first_or_default(empty_labels, "none");

constraint assert(first_score == 10 /\ first_label == "none", "polymorphic lookup failed");

solve satisfy;
output [
  "first_or_default([10, 20], 0) = ", show(first_score), "\n",
  "first_or_default([], \"none\") = ", first_label, "\n"
];
