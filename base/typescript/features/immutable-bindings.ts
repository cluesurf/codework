const port = 8080
const nextPort = port + 1

// @ts-expect-error TS2588: Cannot assign to 'port' because it is a constant.
// port = 9090

console.log(port, nextPort)
