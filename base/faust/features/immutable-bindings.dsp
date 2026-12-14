// Bindings in FAUST are permanently immutable; redefining a symbol fails compilation.
port = 8080;
nextPort = port + 1;

// Attempting to reassign `port` causes a compile-time redefinition error:
// port = 9090;

// Outputs: port -> 8080, nextPort -> 8081
process = port, nextPort;
