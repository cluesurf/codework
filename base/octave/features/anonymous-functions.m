function fn = makeAdder(step)
  fn = @(x) x + step;
endfunction

addFive = makeAdder(5);
printf("%d\n", addFive(7));
