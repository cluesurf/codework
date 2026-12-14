first = 3 + 4i;
second = 1 - 2i;

total = first + second;
product = first * second;
mag = abs(first);
printf("sum=%d+%di prod=%d%di mag=%.1f\n", ...
  real(total), imag(total), real(product), imag(product), mag);
