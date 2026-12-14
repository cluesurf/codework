module LazyPatterns (ignorePair, firstOrDefault) where

ignorePair :: (Int, Int) -> String
ignorePair ~(_, _) = "ok"

firstOrDefault :: Bool -> (Int, Int) -> Int
firstOrDefault False ~(_, _) = 0
firstOrDefault True  ~(x, _) = x

main :: IO ()
main = do
  putStrLn (ignorePair undefined)
  print (firstOrDefault False undefined)
  print (firstOrDefault True (7, undefined))
