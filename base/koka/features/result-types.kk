pub type port-result<a>
  Port-ok(value : a)
  Port-err(message : string)

pub fun parse-port(text : string) : port-result<int>
  match parse-int(text)
    Nothing -> Port-err("invalid port")
    Just(p) ->
      if p >= 1 && p <= 65535 then Port-ok(p)
      else Port-err("out of range")

fun format-result(res : port-result<int>) : string
  match res
    Port-ok(p) -> "Ok(" ++ p.show ++ ")"
    Port-err(msg) -> "Err(" ++ msg ++ ")"

pub fun main()
  println(format-result(parse-port("8080")))
  println(format-result(parse-port("0")))
  println(format-result(parse-port("abc")))
