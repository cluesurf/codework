let base = 10;
let next = base + 5;
// base = 20; // compile error: cannot reassign immutable binding

let var counter = 0;
counter = counter + 1;
counter = counter + 1;

assert(next == 15);
assert(counter == 2);
