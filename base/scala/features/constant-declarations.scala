inline val MAX_RETRIES = 3

def totalAttempts(extra: Int): Int =
  MAX_RETRIES + extra

@main def run(): Unit =
  println(totalAttempts(2))
