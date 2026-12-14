module LazyPatterns (firstOrDefault) where

firstOrDefault :: Bool -> (Int, Int) -> String
firstOrDefault False ~(_, _) = "ok"
firstOrDefault True ~(x, _) = show x

main :: IO ()
main = do
  putStrLn (firstOrDefault False (error "deferred tuple"))
  putStrLn (firstOrDefault True (42, error "unused second"))
