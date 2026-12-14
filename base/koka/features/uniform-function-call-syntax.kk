pub fun shout(text : string) : string
  text.to-upper ++ "!"

pub fun main()
  val result = "hello".shout()
  println(result)
