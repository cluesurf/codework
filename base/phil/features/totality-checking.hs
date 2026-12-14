{-# OPTIONS_GHC -Werror=incomplete-patterns #-}

module TotalityChecking (listLength, sampleLength) where

-- Structurally recursive on the list tail with exhaustive pattern coverage.
listLength :: [a] -> Int
listLength [] = 0
listLength (_ : xs) = 1 + listLength xs

sampleLength :: Int
sampleLength = listLength [1, 2, 3 :: Int]
