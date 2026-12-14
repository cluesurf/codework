items = [3, -1, 4, -2, 5];
total = 0;
for val = items
  if (val < 0)
    continue;
  endif
  total += val;
endfor

printf("%d\n", total);
