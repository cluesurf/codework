def connect(host: String, port: Int, tls: Boolean): String =
  val scheme = if tls then "https" else "http"
  s"$scheme://$host:$port"

@main def run(): Unit =
  println(connect(tls = true, port = 443, host = "example.com"))
