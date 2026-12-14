module WildcardPatterns (middle) where

middle :: (a, b, c) -> b
middle (_, y, _) = y

main :: IO ()
main = do
  print (middle (1 :: Int, 42 :: Int, 9 :: Int))
  putStrLn (middle ("a", "b", "c"))
