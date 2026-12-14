module BlankDiscardIdentifier (secondValue) where

secondValue :: (a, b) -> b
secondValue (_, value) = value

main :: IO ()
main = do
  print (secondValue (10 :: Int, 42 :: Int))
  putStrLn (secondValue ("skip", "keep"))
