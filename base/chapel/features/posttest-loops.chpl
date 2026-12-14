proc count_digits(in n: int): int {
  var digits = 0;
  do {
    digits += 1;
    n /= 10;
  } while n > 0;
  return digits;
}

assert(count_digits(0) == 1);
assert(count_digits(4096) == 4);
writeln(count_digits(0));
writeln(count_digits(4096));
