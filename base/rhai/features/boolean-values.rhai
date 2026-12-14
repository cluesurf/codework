let isReady = true;
let hasError = false;

let can_run = isReady && !hasError;
let blocked = !isReady || hasError;

// Passing an integer like `if 1 { ... }` raises a type error in Rhai.
print(can_run); // true
print(blocked); // false
