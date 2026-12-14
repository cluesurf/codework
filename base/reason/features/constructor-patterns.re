type shape =
  | Circle(float)
  | Rect(float, float);

let area = shape =>
  switch (shape) {
  | Circle(radius) => 3.141592653589793 *. radius *. radius
  | Rect(width, height) => width *. height
  };

let () = {
  assert(area(Rect(3.0, 4.0)) == 12.0);
  assert(abs_float(area(Circle(2.0)) -. 12.566) < 0.001);
  Printf.printf("%.1f, %.3f\n", area(Rect(3.0, 4.0)), area(Circle(2.0)));
};
