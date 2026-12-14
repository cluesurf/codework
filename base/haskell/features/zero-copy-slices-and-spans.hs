module ZeroCopySlicesAndSpans (sliceDemo) where

import qualified Data.ByteString as BS
import Data.ByteString.Internal (toForeignPtr)
import Foreign.ForeignPtr (withForeignPtr)
import Foreign.Ptr (plusPtr)

sliceDemo :: IO (Int, Bool)
sliceDemo = do
  let bytes = BS.pack [10, 20, 30, 40, 50]
      middle = BS.take 3 (BS.drop 1 bytes)
      total = BS.foldl' (\acc byte -> acc + fromIntegral byte) 0 middle
      (baseFp, baseOffset, _) = toForeignPtr bytes
      (sliceFp, sliceOffset, _) = toForeignPtr middle
  sameAddress <-
    withForeignPtr baseFp $ \basePtr ->
      withForeignPtr sliceFp $ \slicePtr ->
        pure (plusPtr basePtr (baseOffset + 1) == plusPtr slicePtr sliceOffset)
  pure (total, sameAddress)

main :: IO ()
main = sliceDemo >>= print
