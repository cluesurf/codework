sumDoubled = total
  where
    numbers = [1, 2, 3]
    doubled = map (* 2) numbers
    total = foldl (+) 0 doubled

main :: IO ()
main = print (sumDoubled :: Int)
