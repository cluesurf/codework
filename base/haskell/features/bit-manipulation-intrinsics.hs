module BitManipulationIntrinsics (inspectBits) where

import Data.Bits (countLeadingZeros, popCount, rotateL)
import Data.Word (Word32)
import Numeric (showHex)

inspectBits :: Word32 -> (Int, Int, Word32)
inspectBits value =
  ( popCount value,
    countLeadingZeros value,
    rotateL value 4
  )

main :: IO ()
main = do
  let (ones, zeros, rotated) = inspectBits 0x000000F5
  putStrLn (show (ones, zeros) ++ " 0x" ++ showHex rotated "")
