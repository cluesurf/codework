library "code";
import Cpp library "<cstdint>";
import Cpp library "<vector>";

class MatrixSummary {
  var n: i64;
  var trace: f64;
  var sum: f64;
  var c00: f64;
  var cmid: f64;
  var cend: f64;
}

fn MultiplyMatrices(n: i64, a: Cpp.std.vector(f64), b: Cpp.std.vector(f64)) -> MatrixSummary {
  var count: i64 = n * n;
  var c: Cpp.std.vector(f64) = Cpp.std.vector(f64)(count, 0.0);

  var i: i64 = 0;
  while (i < n) {
    var i_row: i64 = i * n;
    var k: i64 = 0;
    while (k < n) {
      var aik: f64 = a[i_row + k];
      var k_row: i64 = k * n;
      var j: i64 = 0;
      while (j < n) {
        c[i_row + j] += aik * b[k_row + j];
        j += 1;
      }
      k += 1;
    }
    i += 1;
  }

  var trace: f64 = 0.0;
  i = 0;
  while (i < n) {
    trace += c[i * n + i];
    i += 1;
  }

  var sum: f64 = 0.0;
  i = 0;
  while (i < count) {
    sum += c[i];
    i += 1;
  }

  var mid: i64 = n / 2;
  return {
    .n = n,
    .trace = trace,
    .sum = sum,
    .c00 = c[0],
    .cmid = c[mid * n + mid],
    .cend = c[count - 1]
  };
}
