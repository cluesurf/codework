module RadixLiterals (hexValue, binValue, octValue, allEqual, main) where

import Prelude

import Data.Int (binary, fromStringAs, octal)
import Data.Maybe (Maybe(..))
import Effect (Effect)
import Effect.Console (logShow)

-- PureScript supports 0x hexadecimal literals directly and parses
-- binary and octal bases with Data.Int.fromStringAs.
hexValue :: Int
hexValue = 0x2A

binValue :: Maybe Int
binValue = fromStringAs binary "101010"

octValue :: Maybe Int
octValue = fromStringAs octal "52"

allEqual :: Boolean
allEqual = binValue == Just hexValue && octValue == Just hexValue

main :: Effect Unit
main = do
  logShow hexValue
  logShow allEqual
