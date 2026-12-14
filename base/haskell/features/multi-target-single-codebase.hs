-- Compile one Haskell module to native machine code and JavaScript via GHC backends:
--   ghc -O2 multi-target-single-codebase.hs -o greet-native && ./greet-native
--   javascript-unknown-ghcjs-ghc multi-target-single-codebase.hs -o greet.jsexe && node greet.jsexe/all.js
module MultiTargetSingleCodebase (greet) where

greet :: String -> String
greet name = "Hello, " ++ name ++ "!"

main :: IO ()
main = putStrLn (greet "Ada")
