sumPair :: Int -> Int -> Int
sumPair a b =
  let left = a + 1
      right = b + 1
   in left + right

main :: IO ()
main = print (sumPair 4 6)
