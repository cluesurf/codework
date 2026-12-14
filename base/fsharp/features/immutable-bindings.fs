let port = 8080
let nextPort = port + 1

// Reassigning an immutable binding is rejected at compile time:
// port <- 9090 // error FS0027: This value is not mutable

printfn "%d" nextPort
