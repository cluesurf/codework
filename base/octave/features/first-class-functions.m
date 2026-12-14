function out = addOne(x)
  out = x + 1;
endfunction

function out = square(x)
  out = x * x;
endfunction

ops = {@addOne, @square};
val = 3;
for k = 1:length(ops)
  val = ops{k}(val);
endfor
printf("%d\n", val);
