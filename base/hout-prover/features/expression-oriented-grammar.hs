parityLabel :: Int -> String
parityLabel n = label
  where
    label = if even n then "even" else "odd"

main :: IO ()
main = print (parityLabel 8, parityLabel 7)
