$version: "2.0"

namespace example.server

structure ServerOptions {
    host: String = "localhost"
    port: Integer = 8080
    tls: Boolean = false
}

@examples([
    {
        title: "Override only port while filling host and tls defaults"
        input: { options: { port: 9000 } }
        output: { options: { host: "localhost", port: 9000, tls: false } }
    }
])
operation ResolveOptions {
    input := { @required options: ServerOptions }
    output := { @required options: ServerOptions }
}
