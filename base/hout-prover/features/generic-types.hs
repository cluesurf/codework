firstOrDefault :: [a] -> a -> a
firstOrDefault (x : _) _ = x
firstOrDefault [] fallback = fallback

main :: IO ()
main = do
  print (firstOrDefault [10, 20] (0 :: Int))
  print (firstOrDefault [] "none")
