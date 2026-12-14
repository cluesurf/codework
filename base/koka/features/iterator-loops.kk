pub fun total-chars(words : list<string>) : int
  var total := 0
  words.foreach fn(word)
    total := total + word.count
  total

pub fun main()
  println(total-chars(["ant", "bear", "cat"]))
  println(total-chars([]))
