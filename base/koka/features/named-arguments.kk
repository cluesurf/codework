pub fun connect(host : string, port : int, tls : bool) : string
  val scheme = if tls then "https" else "http"
  scheme ++ "://" ++ host ++ ":" ++ port.show

pub fun main()
  val url = connect(tls = True, port = 443, host = "example.com")
  println(url)
