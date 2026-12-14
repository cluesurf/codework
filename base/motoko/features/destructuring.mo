type Point = {
  x : Int;
  y : Int;
};

let origin : Point = { x = 3; y = 4 };
let { x; y } = origin;
let (name, score) = ("Ada", 42);

assert (x == 3 and y == 4);
assert (name == "Ada" and score == 42);
