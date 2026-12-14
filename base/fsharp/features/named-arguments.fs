type Connection =
    static member Connect(host: string, port: int, tls: bool) =
        let scheme = if tls then "https" else "http"
        $"{scheme}://{host}:{port}"

let url = Connection.Connect(tls = true, port = 443, host = "example.com")
printfn "%s" url
