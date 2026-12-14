trait Printable[A]:
  def render(value: A): String

given Printable[Int] with
  def render(value: Int): String = value.toString

given Printable[Boolean] with
  def render(value: Boolean): String = value.toString

def formatPair[A: Printable, B: Printable](first: A, second: B): String =
  s"${summon[Printable[A]].render(first)}, ${summon[Printable[B]].render(second)}"

@main def run(): Unit =
  println(formatPair(7, true))
