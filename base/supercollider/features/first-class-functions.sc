(
var addOne = { |x| x + 1 };
var square = { |x| x * x };
var ops = [addOne, square];
var result = ops.inject(3, { |acc, fn| fn.value(acc) });
result.postln;
)
