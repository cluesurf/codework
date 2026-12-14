export const port: number = 8080;
export const nextPort: number = port + 1;

// Reassigning an immutable `const` binding fails at compile time:
// port = 9090;

console.log(port, nextPort);
