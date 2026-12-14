-- Profile definition checking and reduction hotspots with Agda's built-in profiler:
--   agda --profile=definitions IntegratedProfilerAndTracer.agda
-- Or compile with GHC runtime profiling enabled:
--   agda --compile --ghc-flag=-prof IntegratedProfilerAndTracer.agda
module IntegratedProfilerAndTracer where

open import Data.Nat using (ℕ; zero; suc; _+_)

fib : ℕ → ℕ
fib zero          = 0
fib (suc zero)    = 1
fib (suc (suc n)) = fib (suc n) + fib n

sample : ℕ
sample = fib 30
