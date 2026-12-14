% The 'end' keyword evaluates to the last valid index along that dimension
[lastVal, prevVal] = lastTwo([10, 20, 30, 40, 50]);
assert(lastVal == 50 && prevVal == 40);

function [lastVal, prevVal] = lastTwo(values)
    lastVal = values(end);
    prevVal = values(end - 1);
end
