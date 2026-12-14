pub fun greet(name : string, punctuation : string = "!") : string
  "Hello, " ++ name ++ punctuation

pub fun main()
  println(greet("Ada"))
  println(greet("Ada", "?"))
