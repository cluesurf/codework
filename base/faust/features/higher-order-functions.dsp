// Higher-order functions take functions as arguments and invoke them directly.
applyTwice(f, value) = f(f(value));

// applyTwice(\(x).(x + 3), 4) -> 10
// applyTwice(\(x).(x * 2), 3) -> 12
firstResult = applyTwice(\(x).(x + 3), 4);
secondResult = applyTwice(\(x).(x * 2), 3);

process = firstResult, secondResult;
