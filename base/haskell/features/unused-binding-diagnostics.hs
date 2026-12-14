{-# OPTIONS_GHC -Wunused-local-binds #-}
module UnusedBindingDiagnostics (computeArea, computeAreaClean) where

-- Emits a GHC unused-binding diagnostic for 'extra'.
computeArea :: Int -> Int -> Int
computeArea width height =
  let extra = width + height
   in width * height

-- Prefixing with an underscore discards the binding cleanly.
computeAreaClean :: Int -> Int -> Int
computeAreaClean width height =
  let _extra = width + height
   in width * height

main :: IO ()
main = print (computeArea 6 7, computeAreaClean 6 7)
