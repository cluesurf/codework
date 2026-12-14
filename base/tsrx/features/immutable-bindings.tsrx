export const port = 8080
export const nextPort = port + 1

// Reassigning a const binding is a compile-time error:
// port = 9090

console.log(port, nextPort)
