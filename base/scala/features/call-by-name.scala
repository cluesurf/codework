var counter = 0

def nextTick(): Int =
  counter += 1
  counter

def repeatTwice(valueExpression: => Int): Int =
  valueExpression + valueExpression

@main def run(): Unit =
  println(repeatTwice(nextTick()))
  println(repeatTwice(nextTick()))
