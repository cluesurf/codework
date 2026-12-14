import chisel3._

sealed trait Shape
case class Circle(radius: Double) extends Shape
case class Rectangle(width: Double, height: Double) extends Shape

def area(shape: Shape): Double = shape match {
  case Circle(r)       => math.Pi * r * r
  case Rectangle(w, h) => w * h
}
