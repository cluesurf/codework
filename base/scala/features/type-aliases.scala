type Point2D = (Double, Double)

def manhattan(point: Point2D): Double =
  math.abs(point._1) + math.abs(point._2)

@main def run(): Unit =
  println(manhattan((3.0, 4.0)))
