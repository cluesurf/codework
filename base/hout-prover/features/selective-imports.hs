module Main where

import Stats (max, min)

-- Referencing `abs (-3)` fails to compile when omitted from the import list.
main :: IO ()
main = print (min (3 :: Int) 7, max (3 :: Int) 7)
