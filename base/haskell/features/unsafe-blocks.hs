{-# LANGUAGE Trustworthy #-}
module UnsafeBlocks (readUnchecked) where

import Foreign.Marshal.Array (peekElemOff, withArray)
import System.IO.Unsafe (unsafePerformIO)

-- Confines unchecked pointer access inside an audited Trustworthy boundary.
-- Importing System.IO.Unsafe inside a Safe module is rejected at compile time.
readUnchecked :: [Int] -> Int -> Int
readUnchecked items index =
  unsafePerformIO (withArray items (`peekElemOff` index))

main :: IO ()
main = print (readUnchecked [10, 20, 30] 2)
