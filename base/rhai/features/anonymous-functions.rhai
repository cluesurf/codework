fn makeAdder(step) {
    |x| x + step
}

let addFive = makeAdder(5);
print(addFive.call(7)); // 12
