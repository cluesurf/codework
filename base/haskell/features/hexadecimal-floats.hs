{-# LANGUAGE HexFloatLiterals #-}
module HexadecimalFloats (exactHalfPlus, sixteen) where

exactHalfPlus :: Double
exactHalfPlus = 0x1.8p-1

sixteen :: Double
sixteen = 0x1.0p4

main :: IO ()
main = do
  print (exactHalfPlus, exactHalfPlus == 0.75)
  print sixteen
