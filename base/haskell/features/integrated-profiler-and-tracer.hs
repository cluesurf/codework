-- Capture a time and allocation profile with GHC's built-in profiler:
--   ghc -O2 -prof -fprof-auto -rtsopts integrated-profiler-and-tracer.hs
--   ./integrated-profiler-and-tracer +RTS -p
module IntegratedProfilerAndTracer (fib) where

fib :: Int -> Int
fib 0 = 0
fib 1 = 1
fib n = fib (n - 1) + fib (n - 2)

main :: IO ()
main = print (fib 30)
