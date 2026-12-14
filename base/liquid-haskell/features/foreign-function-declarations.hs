{-# LANGUAGE ForeignFunctionInterface #-}

module ForeignFunctionDeclarations (cAbs) where

import Foreign.C.Types (CInt (..))

foreign import ccall unsafe "stdlib.h abs"
  cAbs :: CInt -> CInt

main :: IO ()
main = do
  print (cAbs (-42))
  print (cAbs 17)
