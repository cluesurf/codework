module BlankDiscardIdentifier (secondValue) where

secondValue :: (a, b) -> b
secondValue (_, kept) = kept

main :: IO ()
main = do
  print (secondValue (10 :: Int, 42 :: Int))
  putStrLn (secondValue ("skip", "keep"))
