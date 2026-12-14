module CharacterLiterals (letter, omega) where

import Data.Char (ord)

letter :: Char
letter = 'A'

omega :: Char
omega = 'Ω'

main :: IO ()
main = do
  print (ord letter)
  print (ord omega)
