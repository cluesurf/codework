pub fun words(text : string) : list<string>
  text.split(" ")

pub fun main()
  val parts = "alpha beta gamma".words()
  println(parts.length)
  println(parts.join(", "))
