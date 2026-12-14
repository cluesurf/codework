module NestedFunctions

open FStar.Real

let rec sqrt_iter
  (target : real{target >. 0.0R})
  (guess : real{guess >. 0.0R})
  (steps : nat)
  : Tot (r:real{r >. 0.0R}) (decreases steps) =
  if steps = 0 then guess
  else sqrt_iter target ((guess +. (target /. guess)) /. 2.0R) (steps - 1)

let hypotenuse (width : real{width >. 0.0R}) (height : real{height >. 0.0R}) : real =
  let square (value : real) : real = value *. value in
  let sum_sq = square width +. square height in
  sqrt_iter sum_sq 1.0R 20

let diag_3_4 : real = hypotenuse 3.0R 4.0R
let diag_5_12 : real = hypotenuse 5.0R 12.0R
