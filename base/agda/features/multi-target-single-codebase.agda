-- Compile one shared Agda module to native machine code and to JavaScript:
--   agda --compile MultiTargetSingleCodebase.agda && ./MultiTargetSingleCodebase
--   agda --js --js-es6 MultiTargetSingleCodebase.agda
module MultiTargetSingleCodebase where

open import Data.String using (String; _++_)
open import IO using (Main; run; putStrLn)

greet : String → String
greet name = "Hello, " ++ name ++ "!"

main : Main
main = run (putStrLn (greet "Ada"))
