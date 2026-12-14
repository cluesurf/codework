library "destructuring";

class Point {
  var x: i32;
  var y: i32;
}

fn UnpackValues() -> (i32, i32, String, i32) {
  let point: Point = {.x = 3, .y = 4};
  let {.x = x: i32, .y = y: i32} = point;
  let (name: String, score: i32) = ("Ada", 42);
  return (x, y, name, score);
}
