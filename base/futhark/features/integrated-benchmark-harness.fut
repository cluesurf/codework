-- Run warmup and statistically converged timings natively with:
--   futhark bench integrated-benchmark-harness.fut

-- ==
-- entry: benchmark_sum_100
-- compiled input { 100i64 }
-- output { 5050i64 }
entry benchmark_sum_100 (n: i64) : i64 =
  reduce (+) 0 (1...n)
