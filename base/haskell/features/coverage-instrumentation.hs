-- Record exact branch and expression coverage with GHC's built-in HPC tool:
--   ghc -fhpc coverage-instrumentation.hs && ./coverage-instrumentation
--   hpc report coverage-instrumentation
module CoverageInstrumentation (classify) where

classify :: Int -> String
classify n
  | n > 0 = "positive"
  | otherwise = "non-positive"

main :: IO ()
main = putStrLn (classify 5)
