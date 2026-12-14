(* Integer fractions reduce automatically to exact lowest-terms Rationals *)
sum = 1/3 + 1/6;
product = (2/3) * (9/4);

Print[sum];     (* 1/2 *)
Print[product]; (* 3/2 *)
Print[{Head[sum], Numerator[sum], Denominator[sum]}]; (* {Rational, 1, 2} *)
