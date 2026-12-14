module UnicodeCodePointEscapes (badge, scalarValues) where

import Data.Char (ord)

badge :: String
badge = "\x03BB \x1F680"

scalarValues :: String -> [Int]
scalarValues = map ord

main :: IO ()
main = do
  putStrLn badge
  print (scalarValues badge)
