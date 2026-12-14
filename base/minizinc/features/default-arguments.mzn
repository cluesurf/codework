% MiniZinc supplies default argument values by overloading the shorter arity.
function string: greet(string: name, string: punctuation) =
  "Hello, \(name)\(punctuation)";

function string: greet(string: name) =
  greet(name, "!");

string: default_call = greet("Ada");
string: explicit_call = greet("Ada", "?");

constraint assert(default_call == "Hello, Ada!", "default punctuation failed");
constraint assert(explicit_call == "Hello, Ada?", "explicit punctuation failed");

solve satisfy;
output [
  default_call, "\n",
  explicit_call, "\n"
];
