let circleArea = radius => 3.141592653589793 *. radius *. radius;

let () = {
  let area = circleArea(2.5);
  let positiveInfinity = 1.0 /. 0.0;
  let notANumber = 0.0 /. 0.0;
  assert(abs_float(area -. 19.634954084936208) < 1e-12);
  assert(positiveInfinity == infinity);
  assert(Float.is_nan(notANumber) && notANumber != notANumber);
  Printf.printf("%.15f, %f, %b\n", area, positiveInfinity, Float.is_nan(notANumber));
};
