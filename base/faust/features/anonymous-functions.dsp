// FAUST creates anonymous closures using lambda syntax `\(params).(body)`.
makeAdder(step) = \(x).(x + step);

addFive = makeAdder(5);
addTen = makeAdder(10);

// addFive(7) -> 12, addTen(3) -> 13
process = addFive(7), addTen(3);
