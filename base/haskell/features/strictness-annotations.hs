{-# LANGUAGE BangPatterns #-}
module StrictnessAnnotations (strictSum) where

strictSum :: Int -> [Int] -> Int
strictSum !accumulator [] = accumulator
strictSum !accumulator (headItem : rest) = strictSum (accumulator + headItem) rest

main :: IO ()
main = print (strictSum 0 [1, 2, 3, 4, 5])
