function int applyTwice((int -> int) operation, int value) {
  operation(operation(value))
}

plusSix = applyTwice(function(x) { x + 3 }, 4);
timesFour = applyTwice(function(x) { x * 2 }, 3);

println("{plusSix}, {timesFour}");
