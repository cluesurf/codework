pub struct server-options
  host : string = "localhost"
  port : int = 8080
  tls : bool = False

pub fun main()
  val opts = Server-options(port = 9000)
  println(opts.host ++ ":" ++ opts.port.show ++ " tls=" ++ opts.tls.show)
