function ratio = positiveRatio(numerator, denominator)
  assert(denominator > 0, "denominator must be positive");
  ratio = numerator / denominator;
endfunction

printf("%.2f\n", positiveRatio(15, 4));
