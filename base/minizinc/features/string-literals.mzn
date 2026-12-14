% Quoted strings interpret escape sequences such as \" and \n.
string: greeting = "Hello, \"world\"\n";
int: greeting_length = string_length(greeting);

constraint assert(greeting_length == 15, "expected 15 characters including newline");

solve satisfy;
output [
  greeting,
  "length = ", show(greeting_length), "\n"
];
