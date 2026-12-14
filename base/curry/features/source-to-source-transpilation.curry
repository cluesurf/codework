-- Transpile typed Curry to readable Haskell (.curry/kics2/Curry_Greet.hs) via KiCS2
-- or to readable Prolog (.curry/pakcs/Greet.pl) via PAKCS:
--   kics2 :l Greet :eval 'greet "Ada"' :q
module Greet (greet, main) where

greet :: String -> String
greet name = "Hello, " ++ name ++ "!"

main :: IO ()
main = putStrLn (greet "Ada")
