module CharacterLiterals exposing (codePoint, letter, omega, samples)

import Char


letter : Char
letter =
    'A'


omega : Char
omega =
    'Ω'


codePoint : Char -> Int
codePoint character =
    Char.toCode character


samples : ( Int, Int )
samples =
    ( codePoint letter
    , codePoint omega
    )
