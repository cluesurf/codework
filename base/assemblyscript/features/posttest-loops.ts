export function countDigits(value: i32): i32 {
  let remaining: i32 = value < 0 ? -value : value;
  let digits: i32 = 0;
  do {
    remaining = remaining / 10;
    digits += 1;
  } while (remaining > 0);
  return digits;
}

assert(countDigits(0) == 1);
assert(countDigits(4096) == 4);
