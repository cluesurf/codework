{-# LANGUAGE BangPatterns #-}
module ProperTailRecursion (sumTo) where

sumTo :: Integer -> Integer -> Integer
sumTo 0 !accumulator = accumulator
sumTo n !accumulator = sumTo (n - 1) (accumulator + n)

main :: IO ()
main = print (sumTo 100000 0)
