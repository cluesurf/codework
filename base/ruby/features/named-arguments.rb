def connect(host:, port:, tls:)
  scheme = tls ? "https" : "http"
  "#{scheme}://#{host}:#{port}"
end

puts connect(tls: true, port: 443, host: "example.com")
