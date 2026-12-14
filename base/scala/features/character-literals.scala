def codePoint(character: Char): Int =
  character.toInt

@main def run(): Unit =
  val letter: Char = 'A'
  val omega: Char = 'Ω'
  println(codePoint(letter))
  println(codePoint(omega))
