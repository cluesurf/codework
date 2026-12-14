import "array"

connect = (host, port, tls) => {
    scheme = if tls then "https" else "http"
    return "${scheme}://${host}:${string(v: port)}"
}

url = connect(tls: true, port: 443, host: "example.com")

array.from(rows: [{ url: url }]) |> yield(name: "endpoint")
