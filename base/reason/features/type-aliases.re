type point2D = (float, float);

let manhattan = ((x, y): point2D): float => abs_float(x) +. abs_float(y);

let () = {
  let distance = manhattan((3.0, 4.0));
  assert(distance == 7.0);
  Printf.printf("%.1f\n", distance);
};
