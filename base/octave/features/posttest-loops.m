function digits = count_digits(n)
  digits = 0;
  do
    n = floor(n / 10);
    digits += 1;
  until (n == 0)
endfunction

printf("count_digits(0)=%d count_digits(420)=%d\n", count_digits(0), count_digits(420));
