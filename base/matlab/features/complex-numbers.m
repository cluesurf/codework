% MATLAB supports native complex arithmetic with the imaginary suffix i
first = 3 + 4i;
second = 1 - 2i;

total = first + second;
product = first * second;
magnitude = abs(first);

assert(total == (4 + 2i));
assert(product == (11 - 2i));
assert(magnitude == 5.0);
