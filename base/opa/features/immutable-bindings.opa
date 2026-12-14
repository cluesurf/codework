port = 8080;
nextPort = port + 1;

// Plain bindings reject mutation at compile time:
// port <- 9090;

println("port={port}, nextPort={nextPort}");
