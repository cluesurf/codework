library "code";
import Cpp library "<cstdint>";
import Cpp library "<vector>";

class SieveResult {
  var count: i64;
  var last_prime: i64;
  var sum: i64;
}

fn PrimeSieve(limit: i64) -> SieveResult {
  if (limit < 2) {
    return {.count = 0, .last_prime = 0, .sum = 0};
  }

  var is_prime: Cpp.std.vector(u8) = Cpp.std.vector(u8)(limit + 1, 1);
  is_prime[0] = 0;
  is_prime[1] = 0;

  var p: i64 = 2;
  while (p * p <= limit) {
    if (is_prime[p] != 0) {
      var m: i64 = p * p;
      while (m <= limit) {
        is_prime[m] = 0;
        m += p;
      }
    }
    p += 1;
  }

  var count: i64 = 0;
  var last_prime: i64 = 0;
  var sum: i64 = 0;

  var i: i64 = 2;
  while (i <= limit) {
    if (is_prime[i] != 0) {
      count += 1;
      last_prime = i;
      sum += i;
    }
    i += 1;
  }

  return {.count = count, .last_prime = last_prime, .sum = sum};
}
