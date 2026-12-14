module PatternGuards (comparePair) where

comparePair :: (Int, Int) -> String
comparePair (x, y)
  | x == y    = "equal"
  | x > y     = "greater"
  | otherwise = "less"

main :: IO ()
main = do
  putStrLn (comparePair (3, 3))
  putStrLn (comparePair (5, 2))
  putStrLn (comparePair (1, 4))
