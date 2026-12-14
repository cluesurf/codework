% Bound parameter names cannot be reassigned in MiniZinc.
int: port = 8080;
int: next_port = port + 1;

% Reassigning `port = 9090;` is rejected at compile time (multiple assignment).
constraint assert(next_port == 8081, "expected next_port to equal 8081");

solve satisfy;
output [
  "port = ", show(port), ", next_port = ", show(next_port), "\n"
];
