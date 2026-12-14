def fail(message: String): Nothing =
  throw IllegalArgumentException(message)

def requirePositive(n: Int): Int =
  if n > 0 then n else fail("expected positive integer")

@main def run(): Unit =
  println(requirePositive(8))
