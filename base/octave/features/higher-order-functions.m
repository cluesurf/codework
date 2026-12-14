function out = applyTwice(fn, value)
  out = fn(fn(value));
endfunction

result = applyTwice(@(x) x + 3, 4);
printf("%d\n", result);
