proc blockScopeDemo(): (int, int) {
  var total = 10;
  var innerTotal = 0;

  {
    var total = 25;
    innerTotal = total;
  }

  return (innerTotal, total);
}

const result = blockScopeDemo();
assert(result == (25, 10));
writeln(result);
