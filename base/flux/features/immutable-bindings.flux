import "array"

port = 8080
nextPort = port + 1
// Reassigning port = 9090 in the same scope is rejected by the Flux compiler.

array.from(rows: [
    { port: port, nextPort: nextPort },
]) |> yield(name: "port")
