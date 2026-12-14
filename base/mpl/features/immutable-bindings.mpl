let port: Int = 8080;
let nextPort: Int = port + 1; // 8081

// Compile-time error: cannot reassign immutable binding `port`
// port = 9090;

let summary = (port, nextPort);
