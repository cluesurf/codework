let () =
  let first = Complex.{ re = 3.0; im = 4.0 } in
  let second = Complex.{ re = 1.0; im = -2.0 } in
  let sum = Complex.add first second in
  let product = Complex.mul first second in
  let magnitude = Complex.norm first in
  assert (sum = Complex.{ re = 4.0; im = 2.0 });
  assert (product = Complex.{ re = 11.0; im = -2.0 });
  assert (magnitude = 5.0);
  Printf.printf "(%.0f%+.0fi), (%.0f%+.0fi), %.1f\n"
    sum.re sum.im product.re product.im magnitude
