// Struct fields declare defaults filled when omitted at construction
struct ServerOptions:
    host = "localhost"
    port = 8080
    tls = false

let opts = ServerOptions { port: 9000 }
assert opts.host == "localhost" and opts.port == 9000 and not opts.tls
print(opts)
