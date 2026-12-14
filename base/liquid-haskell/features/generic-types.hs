module GenericTypes (firstOrDefault) where

firstOrDefault :: [a] -> a -> a
firstOrDefault (x : _) _        = x
firstOrDefault []      fallback = fallback

main :: IO ()
main = do
  print (firstOrDefault [10, 20 :: Int] 0)
  putStrLn (firstOrDefault ([] :: [String]) "none")
