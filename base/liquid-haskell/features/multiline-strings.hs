{-# LANGUAGE MultilineStrings #-}

module MultilineStrings (address) where

address :: String
address =
  """
  Line 1
  Line 2
  """

main :: IO ()
main = do
  putStrLn address
  print (length (lines address))
