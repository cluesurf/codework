function [quotient, remainder] = divmod(dividend, divisor)
  quotient = floor(dividend / divisor);
  remainder = mod(dividend, divisor);
endfunction

[q, r] = divmod(17, 5);
printf("q=%d r=%d\n", q, r);
