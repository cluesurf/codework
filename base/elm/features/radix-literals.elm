module RadixLiterals exposing (allEqual, values)

import Char


fromRadix : Int -> String -> Int
fromRadix base digits =
    digits
        |> String.toList
        |> List.foldl (\character total -> total * base + (Char.toCode character - Char.toCode '0')) 0


-- Elm supports decimal and 0x hex literals natively; binary and octal parse via radix helper.
values : { hex : Int, binary : Int, octal : Int }
values =
    { hex = 0x2A
    , binary = fromRadix 2 "101010"
    , octal = fromRadix 8 "52"
    }


allEqual : Bool
allEqual =
    values.hex == 42 && values.binary == values.hex && values.octal == values.hex
