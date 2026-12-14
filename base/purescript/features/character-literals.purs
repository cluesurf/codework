module CharacterLiterals (letter, omega, main) where

import Prelude

import Data.Char (toCharCode)
import Effect (Effect)
import Effect.Console (logShow)

letter :: Char
letter = 'A'

omega :: Char
omega = 'Ω'

main :: Effect Unit
main = do
  logShow (toCharCode letter)
  logShow (toCharCode omega)
