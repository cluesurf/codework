type shape =
  | Circle(float)
  | Rectangle(float, float);

let area = shape =>
  switch (shape) {
  | Circle(radius) => 3.141592653589793 *. radius *. radius
  | Rectangle(width, height) => width *. height
  };

let () = {
  let circleArea = area(Circle(2.0));
  let rectArea = area(Rectangle(3.0, 4.0));
  assert(abs_float(circleArea -. 12.56637) < 0.0001);
  assert(rectArea == 12.0);
  Printf.printf("%.5f, %.1f\n", circleArea, rectArea);
};
