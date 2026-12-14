module StringLiterals (greeting) where

greeting :: String
greeting = "Hello, \"world\"\n"

main :: IO ()
main = do
  putStr greeting
  print (length greeting)
