let port = 8080;
let nextPort = port + 1;

// Reassigning an immutable binding is rejected at compile time:
// port = 9090;

assert(port == 8080);
assert(nextPort == 8081);
