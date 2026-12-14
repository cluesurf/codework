module CharacterLiterals (letter, omega, codePoint) where

import Data.Char (ord)

letter :: Char
letter = 'A'

omega :: Char
omega = 'Ω'

codePoint :: Char -> Int
codePoint = ord

main :: IO ()
main = do
  print (codePoint letter)
  print (codePoint omega)
