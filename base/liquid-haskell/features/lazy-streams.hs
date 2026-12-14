module LazyStreams (naturals, firstEvenNaturals) where

{-@ lazy naturals @-}
naturals :: [Int]
naturals = [1 ..]

{-@ firstEvenNaturals :: Nat -> [Int] @-}
firstEvenNaturals :: Int -> [Int]
firstEvenNaturals n = take n (filter even naturals)

main :: IO ()
main = print (firstEvenNaturals 4)
