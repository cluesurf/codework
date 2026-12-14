const port = 8080;
const nextPort = port + 1;

// Reassigning a const binding is rejected at compile time:
// port = 9090;

assert(nextPort == 8081);
writeln(nextPort);
