Scalar n / 0 /, digits / 0 /;
repeat(
   n = floor(n / 10);
   digits = digits + 1;
until n = 0
);
Display digits;
