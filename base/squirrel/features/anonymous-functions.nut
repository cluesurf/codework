function makeAdder(step) {
    return function(x) {
        return x + step;
    };
}

local addFive = makeAdder(5);
print(addFive(7) + "\n");
