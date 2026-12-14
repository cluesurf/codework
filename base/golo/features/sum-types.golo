module demo.SumTypes

union Shape = {
  Circle = { radius }
  Rectangle = { width, height }
}

function area = |shape| -> match {
  when shape: isCircle() then 3.141592653589793 * shape: radius() * shape: radius()
  when shape: isRectangle() then shape: width() * shape: height()
}

function main = |args| {
  println([area(Shape.Circle(2.0)), area(Shape.Rectangle(3.0, 4.0))])
}
