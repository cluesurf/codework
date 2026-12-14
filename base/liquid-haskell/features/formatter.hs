-- Format deterministically in place with Ormolu while preserving Liquid Haskell annotations:
--   ormolu --mode inplace formatter.hs
module Formatter (greet) where

greet :: String -> String
greet name =
  if null name
    then "Hello!"
    else "Hello, " ++ name ++ "!"

main :: IO ()
main = putStrLn (greet "Ada")
