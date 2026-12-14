% Functions overload cleanly on both parameter types and arity.
function string: describe(int: value) =
  "int: " ++ show(value);

function string: describe(string: value) =
  "text: " ++ value;

function string: describe(int: first, int: second) =
  "pair: " ++ show(first + second);

constraint assert(describe(42) == "int: 42", "int overload failed");
constraint assert(describe("hi") == "text: hi", "string overload failed");
constraint assert(describe(3, 4) == "pair: 7", "binary overload failed");

solve satisfy;
output [
  describe(42), "\n",
  describe("hi"), "\n",
  describe(3, 4), "\n"
];
