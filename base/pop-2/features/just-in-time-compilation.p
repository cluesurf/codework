comment Incremental POP-2 compiler compiles functions to native code on load;
function sum_step n;
  vars i total;
  0 -> total;
  for i from 1 to n do
    total + i -> total
  close;
  total
end;

sum_step(100000) =>
