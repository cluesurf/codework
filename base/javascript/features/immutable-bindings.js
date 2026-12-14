const port = 8080
const nextPort = port + 1

try {
  // Reassigning a const binding throws TypeError at runtime:
  // port = 9090
  console.log(port, nextPort)
} catch (error) {
  console.log(error.name)
}
