module TypeInference (doubledSum) where

doubledSum =
  let numbers = [1, 2, 3]
      doubled = map (* 2) numbers
      total   = sum doubled
  in total

main :: IO ()
main = print doubledSum
