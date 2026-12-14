proc sumSquaresParallel(n: int): int {
  var total = 0;
  coforall i in 1..n with (+ reduce total) {
    total += i * i;
  }
  return total;
}

assert(sumSquaresParallel(4) == 30);
assert(sumSquaresParallel(16) == 1496);
writeln(sumSquaresParallel(16));
