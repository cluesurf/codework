let Shape = [|
  'Circle Number,
  'Rectangle { width : Number, height : Number },
|]
in
let area : Shape -> Number = match {
  'Circle radius => 3.141592653589793 * radius * radius,
  'Rectangle { width, height } => width * height,
}
in
{
  circle = area ('Circle 2.0),
  rectangle = area ('Rectangle { width = 3.0, height = 4.0 }),
}
