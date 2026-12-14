% All MiniZinc bindings are immutable by default; reassignment is rejected.
int: base = 10;
int: next = base + 5;

% Sequential updates are modeled declaratively as indexed states rather than mutation.
array[0..2] of int: counter_steps = [0, 1, 2];
int: count = counter_steps[2];

% Reassigning `base = 20;` fails at compile time as a multiple assignment.
constraint assert(base == 10 /\ next == 15 /\ count == 2, "unexpected values");

solve satisfy;
output [
  "base = ", show(base),
  ", next = ", show(next),
  ", count = ", show(count), "\n"
];
