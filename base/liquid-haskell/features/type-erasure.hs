module TypeErasure (Box (..), sameRuntimeBox) where

import Data.Typeable (typeOf, typeRepTyCon)

newtype Box a = Box a
  deriving (Show)

sameRuntimeBox :: Bool
sameRuntimeBox =
  let intBox    = Box (1 :: Int)
      stringBox = Box ("a" :: String)
   in typeRepTyCon (typeOf intBox) == typeRepTyCon (typeOf stringBox)

main :: IO ()
main = print sameRuntimeBox
