def connect(host: String, port: Int, tls: Bool) -> String
  scheme = if tls
    "https"
  else
    "http"
  end
  "#{scheme}://#{host}:#{port}"
end

def main() -> Void
  url = connect(tls: true, port: 443, host: "example.com")
  puts(url)
end
