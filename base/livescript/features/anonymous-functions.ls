make-adder = (step) -> (x) -> x + step
add-five = make-adder 5

console.log add-five 7
