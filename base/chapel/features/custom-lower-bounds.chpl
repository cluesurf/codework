proc sumExtremes(): int {
  var temps: [-2..2] int = [-10, -5, 0, 5, 10];
  return temps[-2] + temps[2];
}

assert(sumExtremes() == 0);
writeln(sumExtremes());
