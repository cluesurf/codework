% cumsum and cumprod perform inclusive prefix scans directly over arrays
runningSum = cumsum([3, 1, 4, 1, 5]);
runningProduct = cumprod([1, 2, 3, 4]);

assert(isequal(runningSum, [3, 4, 8, 9, 14]));
assert(isequal(runningProduct, [1, 2, 6, 24]));
