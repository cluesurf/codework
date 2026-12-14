-- Type aliases are transparent synonyms interchangeable with the underlying type.
let Point2D = { _1 : Natural, _2 : Natural }

let FloatPoint2D = { _1 : Double, _2 : Double }

let manhattan
    : Point2D -> Natural
    = \(p : Point2D) -> p._1 + p._2

let floatPair
    : FloatPoint2D
    = { _1 = 3.0, _2 = 4.0 }

let _ = assert : manhattan { _1 = 3, _2 = 4 } === 7

in  { Point2D, FloatPoint2D, manhattan, floatPair }
