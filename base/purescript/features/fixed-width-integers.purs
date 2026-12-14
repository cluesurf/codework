module FixedWidthIntegers (Int8(..), UInt16(..), Int64(..), class FixedWidth, byteSize, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log, logShow)
import JS.BigInt (BigInt)
import JS.BigInt as BigInt
import Type.Proxy (Proxy(..))

-- PureScript's built-in Int is fixed 32-bit signed (4 bytes, top = 2147483647).
newtype Int8 = Int8 Int
newtype UInt16 = UInt16 Int
newtype Int64 = Int64 BigInt

class FixedWidth a where
  byteSize :: Proxy a -> Int

instance FixedWidth Int8 where
  byteSize _ = 1

instance FixedWidth UInt16 where
  byteSize _ = 2

instance FixedWidth Int where
  byteSize _ = 4

instance FixedWidth Int64 where
  byteSize _ = 8

main :: Effect Unit
main = do
  let small = Int8 127
  let port = UInt16 65535
  let counter = Int64 (BigInt.fromInt 1000000 * BigInt.fromInt 1000000)
  logShow (byteSize (Proxy :: Proxy Int8))
  logShow (byteSize (Proxy :: Proxy UInt16))
  logShow (byteSize (Proxy :: Proxy Int64))
  case small, port, counter of
    Int8 s, UInt16 p, Int64 c -> do
      logShow s
      logShow p
      log (BigInt.toString c)
