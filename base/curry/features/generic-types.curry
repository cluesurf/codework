module GenericTypes (firstOrDefault) where

firstOrDefault :: [a] -> a -> a
firstOrDefault []    fallback = fallback
firstOrDefault (x:_) _        = x

main :: IO ()
main = do
  print (firstOrDefault [10, 20] (0 :: Int))
  putStrLn (firstOrDefault [] "none")
