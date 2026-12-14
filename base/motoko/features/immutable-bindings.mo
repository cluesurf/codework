let port : Nat = 8080;
let nextPort : Nat = port + 1;

// Attempting to reassign an immutable binding is rejected at compile time:
// port := 9090; // compile error: expected mutable assignment target

assert (port == 8080);
assert (nextPort == 8081);
