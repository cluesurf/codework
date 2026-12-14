one sig Pioneer {
  entry: String -> Int
}

fact {
  Pioneer.entry = "Ada" -> 1843
}

fun firstElem: String { Pioneer.entry.Int }
fun secondElem: Int { String.(Pioneer.entry) }

assert checkPair {
  firstElem = "Ada" and secondElem = 1843
}

check checkPair for 1, 12 Int
