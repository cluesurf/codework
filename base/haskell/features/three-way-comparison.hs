module ThreeWayComparison (orderings) where

orderings :: (Ordering, Ordering, Ordering)
orderings =
  ( compare (3 :: Int) 7,
    compare (5 :: Int) 5,
    compare (9 :: Int) 2
  )

main :: IO ()
main = print orderings
