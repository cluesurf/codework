module LazyStreams (naturals, firstEvenNaturals) where

naturals :: [Int]
naturals = [1 ..]

firstEvenNaturals :: Int -> [Int]
firstEvenNaturals count = take count (filter (\n -> n `mod` 2 == 0) naturals)

main :: IO ()
main = print (firstEvenNaturals 4)
