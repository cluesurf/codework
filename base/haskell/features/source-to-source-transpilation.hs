-- Transpile typed Haskell into runnable JavaScript with GHC's JS backend:
--   javascript-unknown-ghcjs-ghc -O1 source-to-source-transpilation.hs -o greet.jsexe
--   node greet.jsexe/all.js
module SourceToSourceTranspilation (greet) where

greet :: String -> String
greet name = "Hello, " ++ name ++ "!"

main :: IO ()
main = putStrLn (greet "Ada")
