function [quotient, remainder] = divmod(dividend, divisor)
    quotient = floor(dividend / divisor);
    remainder = modulo(dividend, divisor);
endfunction

[q, r] = divmod(17, 5);
disp([q, r]); // 3  2
