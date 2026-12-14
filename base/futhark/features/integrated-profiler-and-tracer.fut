-- Capture profiling data and render annotated hotspot reports with:
--   futhark bench --profile --json=fib.json integrated-profiler-and-tracer.fut
--   futhark profile fib.json

-- ==
-- entry: fib
-- compiled input { 30i64 }
-- output { 832040i64 }
entry fib (n: i64) : i64 =
  let (a, _) =
    loop (a, b) = (0i64, 1i64) for _i < n do
      (b, a + b)
  in a
