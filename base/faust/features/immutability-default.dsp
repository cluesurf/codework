// All FAUST bindings are immutable by default; rebinding `base` is a compile error.
base = 10;
next = base + 5;

// Stateful counting uses explicit recursive feedback (~) instead of mutation.
// Starts at 1 on tick 0, increments to 2 on tick 1, and holds at 2.
counter = +(1) ~ min(1);

// Outputs: base -> 10, next -> 15, counter -> 1, 2, 2, ...
process = base, next, counter;
