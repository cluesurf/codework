module StringLiterals (greeting, greetingLength) where

greeting :: String
greeting = "Hello, \"world\"\n"

greetingLength :: Int
greetingLength = length greeting

main :: IO ()
main = do
  putStr greeting
  print greetingLength
