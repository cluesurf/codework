proc blur_x(src: [?D] real, y: int, ref rowOut: [] real) {
  for x in D.dim(1).low+1..D.dim(1).high-1 {
    rowOut[x] = (src[y, x - 1] + src[y, x] + src[y, x + 1]) / 3.0;
  }
}

proc blur_y(src: [?D] real): [D] real {
  var outImg: [D] real;
  var ring: [0..2, D.dim(1)] real; // 3-row rolling producer buffer
  const yLow = D.dim(0).low, yHigh = D.dim(0).high;
  const xInner = D.dim(1).low+1..D.dim(1).high-1;

  blur_x(src, yLow, ring[yLow % 3, ..]);
  blur_x(src, yLow + 1, ring[(yLow + 1) % 3, ..]);

  for y in yLow+1..yHigh-1 {
    blur_x(src, y + 1, ring[(y + 1) % 3, ..]);
    for x in xInner {
      outImg[y, x] = (ring[(y - 1) % 3, x] + ring[y % 3, x] + ring[(y + 1) % 3, x]) / 3.0;
    }
  }
  return outImg;
}

var img: [0..3, 0..3] real = 9.0;
const blurred = blur_y(img);
assert(blurred[1, 1] == 9.0);
writeln(blurred[1, 1]);
