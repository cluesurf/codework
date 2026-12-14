{-# LANGUAGE BangPatterns #-}

module StrictnessAnnotations (strictSum) where

{-@ strictSum :: Int -> xs:[Int] -> Int / [len xs] @-}
strictSum :: Int -> [Int] -> Int
strictSum !accumulator []       = accumulator
strictSum !accumulator (x : xs) = strictSum (accumulator + x) xs

main :: IO ()
main = print (strictSum 0 [1, 2, 3, 4, 5])
