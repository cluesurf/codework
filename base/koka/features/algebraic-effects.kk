effect ask
  fun ask() : string

pub fun greet() : ask string
  "Hello, " ++ ask() ++ "!"

pub fun main()
  with fun ask() "Ada"
  println(greet())
