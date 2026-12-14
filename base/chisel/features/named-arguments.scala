import chisel3._

def connect(host: String, port: Int, tls: Boolean): String = {
  val scheme = if (tls) "https" else "http"
  s"$scheme://$host:$port"
}

val url: String = connect(tls = true, port = 443, host = "example.com")
