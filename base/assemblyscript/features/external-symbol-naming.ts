function computeTotal(first: i32, second: i32): i32 {
  return first + second;
}

// Exposes WebAssembly export symbol "math_sum_v1" independently of computeTotal.
export { computeTotal as math_sum_v1 };

assert(computeTotal(11, 9) == 20);
