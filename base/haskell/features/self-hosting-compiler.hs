-- GHC is self-hosted in Haskell; Hadrian bootstraps stage-1 -> stage-2 -> stage-3:
--   hadrian/build --flavour=quick --freeze1 stage2:exe:ghc-bin
--   hadrian/build --flavour=quick --freeze2 stage3:exe:ghc-bin
--   cmp _build/stage2/bin/ghc _build/stage3/bin/ghc
module SelfHostingCompiler (stageLabel) where

stageLabel :: Int -> String
stageLabel stage = "ghc-stage-" ++ show stage

main :: IO ()
main = putStrLn (stageLabel 2 ++ " == " ++ stageLabel 3)
