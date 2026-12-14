type point =
  | Point(int, int);

let () = {
  let Point(x, y) = Point(3, 4);
  let (name, score) = ("Ada", 42);
  assert(x == 3 && y == 4);
  assert(name == "Ada" && score == 42);
  Printf.printf("(%d, %d) %s=%d\n", x, y, name, score);
};
