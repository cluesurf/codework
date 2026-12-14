module UnicodeCodePointEscapes exposing (badge, scalarValues)

import Char


badge : String
badge =
    "\u{03BB} \u{1F680}"


scalarValues : List Int
scalarValues =
    badge
        |> String.toList
        |> List.map Char.toCode
