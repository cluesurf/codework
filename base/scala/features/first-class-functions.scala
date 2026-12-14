def addOne(x: Int): Int = x + 1
def square(x: Int): Int = x * x

def applyAll(steps: List[Int => Int], initial: Int): Int =
  steps.foldLeft(initial)((current, step) => step(current))

@main def run(): Unit =
  val pipeline: List[Int => Int] = List(addOne, square)
  println(applyAll(pipeline, 3))
