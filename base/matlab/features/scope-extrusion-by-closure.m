% Returned closures keep captured local variables alive after the creator exits
addSeven = makeAdder(7);
addTen = makeAdder(10);

assert(addSeven(5) == 12);
assert(addTen(5) == 15);

function fn = makeAdder(offset)
    fn = @(value) value + offset;
end
