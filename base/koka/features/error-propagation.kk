effect port-error
  final ctl fail-port(reason : string) : a

pub type port-result<a>
  Port-ok(value : a)
  Port-err(reason : string)

fun parse-port(raw : string) : port-error int
  match parse-int(raw)
    Just(p) -> p
    Nothing -> fail-port("invalid port")

fun check-privileged(port : int) : port-error int
  if port < 1024 then fail-port("privileged port")
  else port

pub fun open-port(raw : string) : port-result<int>
  with handler
    return(port) Port-ok(port)
    final ctl fail-port(msg) Port-err(msg)
  check-privileged(parse-port(raw))

pub fun main()
  match open-port("8080")
    Port-ok(p) -> println("Ok(" ++ p.show ++ ")")
    Port-err(m) -> println("Err(" ++ m ++ ")")
  match open-port("80")
    Port-ok(p) -> println("Ok(" ++ p.show ++ ")")
    Port-err(m) -> println("Err(" ++ m ++ ")")
