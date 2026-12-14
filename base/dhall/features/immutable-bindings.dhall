-- Bindings are strictly immutable; reassigning port = 9090 is not valid syntax.
let port = 8080

let nextPort = port + 1

let _ = assert : port === 8080

let _ = assert : nextPort === 8081

in  { port, nextPort }
