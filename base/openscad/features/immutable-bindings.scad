// Bindings in OpenSCAD are immutable within a lexical scope
port = 8080;
next_port = port + 1;

// Reassigning `port = 9090;` in the same scope triggers an overwrite warning
// and replaces the compile-time binding rather than mutating sequentially.
echo(port, next_port); // ECHO: 8080, 8081
