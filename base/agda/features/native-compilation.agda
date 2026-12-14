-- Compile into a standalone native binary via Agda's GHC backend:
--   agda --compile NativeCompilation.agda && ./NativeCompilation
module NativeCompilation where

open import IO using (Main; run; putStrLn)

main : Main
main = run (putStrLn "Hello, Ada!")
