function steps = halvings(n)
  steps = 0;
  while (n > 1)
    n = floor(n / 2);
    steps += 1;
  endwhile
endfunction

printf("halvings(1)=%d halvings(8)=%d\n", halvings(1), halvings(8));
