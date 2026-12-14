{-# LANGUAGE NumericUnderscores #-}

module DigitSeparators (oneMillion, matchesPlain) where

{-@ oneMillion :: { v:Int | v == 1000000 } @-}
oneMillion :: Int
oneMillion = 1_000_000

{-@ matchesPlain :: { v:Bool | v } @-}
matchesPlain :: Bool
matchesPlain = oneMillion == 1000000

main :: IO ()
main = print matchesPlain
