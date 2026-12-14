module PointerArithmetic (inspectPointer) where

import Data.Int (Int32)
import Foreign.Marshal.Array (advancePtr, withArray)
import Foreign.Ptr (minusPtr)
import Foreign.Storable (peek, sizeOf)

inspectPointer :: IO (Int32, Int)
inspectPointer =
  withArray ([10, 20, 30, 40] :: [Int32]) $ \ptr -> do
    third <- peek (advancePtr ptr 2)
    let deltaBytes = advancePtr ptr 3 `minusPtr` ptr
        deltaElements = deltaBytes `div` sizeOf (0 :: Int32)
    pure (third, deltaElements)

main :: IO ()
main = inspectPointer >>= print
