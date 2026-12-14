fn sum_100() -> Int {
  let mut total = 0
  for i = 1; i <= 100; i = i + 1 {
    total += i
  }
  total
}

// Run natively with: `moon bench`
test "benchmark_sum_100" (b : @bench.T) {
  b.bench(fn() { b.keep(sum_100()) })
}
