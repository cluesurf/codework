module LazyStreams (naturals, firstEvenNaturals) where

naturals :: [Int]
naturals = [1 ..]

firstEvenNaturals :: Int -> [Int]
firstEvenNaturals count = take count (filter even naturals)

main :: IO ()
main = print (firstEvenNaturals 4)
