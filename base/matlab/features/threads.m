% Background thread pool (parfeval on backgroundPool / Parallel Computing Toolbox)
firstFuture = parfeval(backgroundPool, @sum, 1, [1, 2, 3]);
secondFuture = parfeval(backgroundPool, @sum, 1, [4, 5, 6]);

firstPart = fetchOutputs(firstFuture);
secondPart = fetchOutputs(secondFuture);
combined = firstPart + secondPart;

assert(combined == 21);
