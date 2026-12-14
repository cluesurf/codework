increment = (x) -> x + 1
square = (x) -> x * x

inc-then-square = increment >> square
console.log inc-then-square 4
