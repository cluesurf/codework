pub struct serializer<a>
  encode-value : (a) -> string

pub val int/serializer : serializer<int> =
  Serializer(fn(n) n.show)

pub val string/serializer : serializer<string> =
  Serializer(fn(s) "\"" ++ s ++ "\"")

pub fun encode(value : a, ?serializer : serializer<a>) : string
  val encode-fn = serializer.encode-value
  encode-fn(value)

pub fun main()
  println(encode(42))
  println(encode("ok"))
