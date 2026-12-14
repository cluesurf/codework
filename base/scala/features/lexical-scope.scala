val base = 10

def addBase(x: Int): Int =
  x + base

def callWithLocalBase(): Int =
  val base = 100
  addBase(5)

@main def run(): Unit =
  println(callWithLocalBase())
