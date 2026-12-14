const first = 3.0 + 4.0i;
const second = 1.0 - 2.0i;

const sum = first + second;
const product = first * second;
const magnitude = abs(first);

assert(sum == 4.0 + 2.0i);
assert(product == 11.0 - 2.0i);
assert(magnitude == 5.0);
writeln("sum=", sum, " product=", product, " magnitude=", magnitude);
