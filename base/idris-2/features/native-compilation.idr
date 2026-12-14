-- Compile to a standalone native executable using the C backend (RefC):
--   idris2 --cg refc -o hello native-compilation.idr
--   ./build/exec/hello
module Main

main : IO ()
main = putStrLn "Hello, Ada!"
