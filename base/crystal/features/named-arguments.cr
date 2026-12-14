def connect(host : String, port : Int32, tls : Bool) : String
  scheme = tls ? "https" : "http"
  "#{scheme}://#{host}:#{port}"
end

puts connect(tls: true, port: 443, host: "example.com")
