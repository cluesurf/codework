{-# LANGUAGE NumericUnderscores #-}
module DigitSeparators (oneMillion, matchesPlain) where

oneMillion :: Int
oneMillion = 1_000_000

matchesPlain :: Bool
matchesPlain = oneMillion == 1000000

main :: IO ()
main = print (oneMillion, matchesPlain)
