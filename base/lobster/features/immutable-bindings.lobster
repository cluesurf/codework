// let creates an immutable binding whose value cannot be reassigned
let port = 8080
let next_port = port + 1
// port = 9090  // compile error: cannot assign to immutable variable

print([port, next_port])
