-- Emit bit-for-bit identical binaries across build directories and timestamps:
--   ghc -O2 -fhide-source-paths -fobject-determinism reproducible-deterministic-binaries.hs -o hello
--   sha256sum build_dir_1/hello build_dir_2/hello
module Main (main) where

main :: IO ()
main = putStrLn "Hello, Ada!"
