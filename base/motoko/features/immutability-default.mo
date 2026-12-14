let base : Nat = 10;
let next : Nat = base + 5;
// base := 20; // compile error: immutable let binding cannot be reassigned

var count : Nat = 0;
count += 1;
count += 1;

assert (base == 10);
assert (next == 15);
assert (count == 2);
