% Anonymous functions capture outer variables into first-class closures
makeAdder = @(step) @(value) value + step;
addFive = makeAdder(5);
addTen = makeAdder(10);

assert(addFive(7) == 12);
assert(addTen(3) == 13);
