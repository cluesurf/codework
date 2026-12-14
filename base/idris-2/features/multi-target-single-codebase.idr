-- Compile the exact same Idris 2 source to multiple backends:
--   idris2 --cg node -o greet.js multi-target-single-codebase.idr
--   idris2 --cg refc -o greet multi-target-single-codebase.idr
module Main

greet : String -> String
greet name = "Hello, " ++ name ++ "!"

main : IO ()
main = putStrLn (greet "Ada")
