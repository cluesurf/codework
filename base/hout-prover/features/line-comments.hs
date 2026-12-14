-- Double an integer value using a full-line comment above the declaration.
doubleValue :: Int -> Int
doubleValue n =
  2 * n -- multiply the input by 2

main :: IO ()
main = print (doubleValue 21)
