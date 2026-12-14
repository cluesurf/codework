connect <- function(host, port, tls) {
  scheme <- if (tls) "https" else "http"
  sprintf("%s://%s:%d", scheme, host, port)
}

url <- connect(tls = TRUE, port = 443L, host = "example.com")
print(url)
