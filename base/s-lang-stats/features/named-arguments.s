connect <- function(host, port, tls) {
  scheme <- if (tls) "https" else "http"
  paste(scheme, "://", host, ":", port, sep = "")
}

connect(tls = TRUE, port = 443, host = "example.com")
