module RawPointers (mutateThroughPointer) where

import Foreign.Marshal.Alloc (alloca)
import Foreign.Ptr (Ptr)
import Foreign.Storable (peek, poke)

writeTwentyFive :: Ptr Int -> IO ()
writeTwentyFive ptr = poke ptr 25

mutateThroughPointer :: IO Int
mutateThroughPointer =
  alloca $ \ptr -> do
    poke ptr 10
    writeTwentyFive ptr
    peek ptr

main :: IO ()
main = mutateThroughPointer >>= print
