function connect(; host::String, port::Int, tls::Bool)::String
    scheme = tls ? "https" : "http"
    return "$(scheme)://$(host):$(port)"
end

url = connect(tls = true, port = 443, host = "example.com")
println(url)
