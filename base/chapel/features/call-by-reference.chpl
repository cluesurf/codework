proc swapValues(ref left: int, ref right: int) {
  const saved = left;
  left = right;
  right = saved;
}

var alpha = 10;
var beta = 25;
swapValues(alpha, beta);

assert(alpha == 25 && beta == 10);
writeln((alpha, beta));
