% Composite records and nested arrays compare structurally by value.
type Node = record(string: label, array[int] of int: items);

Node: left = (label: "a", items: [1, 2]);
Node: right = (label: "a", items: [1, 2]);
Node: other = (label: "a", items: [1, 3]);

bool: equal_pair = (left == right);
bool: distinct_pair = (left == other);

constraint assert(equal_pair /\ not distinct_pair, "structural equality check failed");

solve satisfy;
output [
  "left == right -> ", show(equal_pair), "\n",
  "left == other -> ", show(distinct_pair), "\n"
];
