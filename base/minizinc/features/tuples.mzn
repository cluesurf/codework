% Tuples pack fixed-arity heterogeneous values accessed by 1-based position.
tuple(string, int): pioneer = ("Ada", 1843);

string: first_item = pioneer.1;
int: second_item = pioneer.2;

constraint assert(first_item == "Ada" /\ second_item == 1843, "tuple access failed");

solve satisfy;
output [
  "first = ", first_item, ", second = ", show(second_item), "\n"
];
