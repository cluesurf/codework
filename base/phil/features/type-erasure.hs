module TypeErasure (Box (..), sameRuntimeBox) where

import Data.Typeable (typeOf, typeRepTyCon)

data Box a = Box a
  deriving (Eq, Show)

sameRuntimeBox :: Bool
sameRuntimeBox =
  let intBox = Box (1 :: Int)
      strBox = Box ("a" :: String)
   in typeRepTyCon (typeOf intBox) == typeRepTyCon (typeOf strBox)
