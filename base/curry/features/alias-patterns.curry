module AliasPatterns (inspect) where

inspect :: (Int, Int) -> (Int, (Int, Int))
inspect whole@(x, y) = (x + y, whole)

main :: IO ()
main = do
  print (inspect (3, 7))
  print (inspect (0, 5))
