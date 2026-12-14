words = {"ant", "bear", "cat"};
total = 0;
for item = words
  total += length(item{1});
endfor

printf("%d\n", total);
