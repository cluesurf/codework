-- Compile to a standalone native binary with KiCS2 (via GHC):
--   kics2 :l NativeCompilation :save :q && ./NativeCompilation
-- Or with the Muenster Curry Compiler (MCC):
--   cyc NativeCompilation.curry -o hello && ./hello
module NativeCompilation (main) where

main :: IO ()
main = putStrLn "Hello, Ada!"
