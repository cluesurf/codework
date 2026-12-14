module demo.TaggedUnions

union Shape = {
  Circle = { radius }
  Rect = { width, height }
}

function area = |shape| -> match {
  when shape: isCircle() then 3.141592653589793 * shape: radius() * shape: radius()
  when shape: isRect() then shape: width() * shape: height()
  otherwise raise("unknown variant")
}

function main = |args| {
  println([area(Shape.Circle(2.0)), area(Shape.Rect(3.0, 4.0))])
}
