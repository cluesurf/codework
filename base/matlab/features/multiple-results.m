% Functions declare multiple output variables directly in their signature
[quotient, remainder] = divmod(17, 5);
assert(quotient == 3 && remainder == 2);

function [quotient, remainder] = divmod(dividend, divisor)
    quotient = fix(dividend / divisor);
    remainder = rem(dividend, divisor);
end
