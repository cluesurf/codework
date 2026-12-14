/** Doubles an integer value.
  *
  * @param n integer to double
  * @return twice the input value
  */
def double(n: Int): Int =
  2 * n

@main def run(): Unit =
  println(double(6))
