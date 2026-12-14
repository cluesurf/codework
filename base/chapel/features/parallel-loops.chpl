proc parallel_square(xs: [?D] int): [D] int {
  var ys: [D] int;
  forall i in D {
    ys[i] = xs[i] * xs[i];
  }
  return ys;
}

const ys = parallel_square([1, 2, 3, 4, 5, 6]);
assert(ys[0] == 1 && ys[5] == 36);
writeln(ys);
