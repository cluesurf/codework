{-# LANGUAGE ForeignFunctionInterface #-}
module CallingConventionSelection (addIntegers, callThroughCAbi) where

import Control.Exception (bracket, evaluate)
import Foreign.C.Types (CInt (..))
import Foreign.Ptr (FunPtr, freeHaskellFunPtr)

type BinaryCInt = CInt -> CInt -> CInt

foreign import ccall "wrapper"
  makeAddPtr :: BinaryCInt -> IO (FunPtr BinaryCInt)

foreign import ccall "dynamic"
  invokeAddPtr :: FunPtr BinaryCInt -> BinaryCInt

addIntegers :: BinaryCInt
addIntegers left right = left + right

callThroughCAbi :: CInt -> CInt -> IO CInt
callThroughCAbi left right =
  bracket (makeAddPtr addIntegers) freeHaskellFunPtr $ \fnPtr ->
    evaluate (invokeAddPtr fnPtr left right)

main :: IO ()
main = callThroughCAbi 19 23 >>= print
