type trafficLight =
  | Red
  | Yellow
  | Green;

let nextLight = light =>
  switch (light) {
  | Red => Green
  | Green => Yellow
  | Yellow => Red
  };

let () = {
  assert(nextLight(Red) == Green);
  assert(nextLight(Green) == Yellow);
  assert(nextLight(Yellow) == Red);
  print_endline("all traffic light transitions verified");
};
