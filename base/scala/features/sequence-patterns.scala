import scala.collection.{+:, :+}

def endsSum(xs: List[Int]): Int = xs match
  case first +: (_ :+ last) => first + last
  case List(only) => only
  case Nil => 0

@main def run(): Unit =
  println(endsSum(List(10, 20, 30, 5)))
  println(endsSum(List(9)))
  println(endsSum(Nil))
