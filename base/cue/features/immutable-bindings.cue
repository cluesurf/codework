// Once bound to a concrete value, a CUE field cannot be reassigned to a different value.
port:     8080
nextPort: port + 1 // 8081

// Unifying port with 9090 produces a conflict error (bottom _|_):
// conflict: port & 9090
