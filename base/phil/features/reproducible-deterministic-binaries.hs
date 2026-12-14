module Main (main) where

-- Build twice from distinct directories with deterministic flags:
-- SOURCE_DATE_EPOCH=0 ghc -O2 -fhide-source-paths -fobject-determinism \
--   -fforce-recomp -o build_dir_1/hello reproducible-deterministic-binaries.hs
-- Both output binaries produce identical SHA-256 digests.
main :: IO ()
main = putStrLn "Hello, Ada!"
