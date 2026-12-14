type Elem[X] = X match
  case String => Char
  case Array[t] => t
  case Int => Int

def firstElem[X](xs: X): Elem[X] = xs match
  case text: String => text.charAt(0)
  case items: Array[t] => items(0)
  case number: Int => number

@main def run(): Unit =
  println(firstElem(Array(true, false)))
  println(firstElem("abc"))
