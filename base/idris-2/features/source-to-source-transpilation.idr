-- Transpile typed Idris 2 directly to readable JavaScript via the Node codegen:
--   idris2 --cg node -o greet.js source-to-source-transpilation.idr
--   node build/exec/greet.js
module Main

greet : String -> String
greet name = "Hello, " ++ name ++ "!"

main : IO ()
main = putStrLn (greet "Ada")
