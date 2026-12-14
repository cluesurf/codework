type Point {
  x : Number,
  y : Number
}

module UnpackDemo {
  fun unpack : Tuple(Number, Number, String, Number) {
    let point = { x: 3, y: 4 }
    let {x, y} = point
    let pair = {"Ada", 42}
    let {name, score} = pair
    {x, y, name, score}
  }
}
