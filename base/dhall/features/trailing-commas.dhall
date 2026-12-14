-- Dhall accepts optional trailing commas in multi-line lists and records.
let colors
    : List Text
    = [ "red"
      , "green"
      , "blue"
      ,
      ]

let Pair =
      { first : Text
      , second : Text
      ,
      }

let joinTwo
    : Pair -> Text
    = \(pair : Pair) -> "${pair.first}-${pair.second}"

let _ = assert : List/length Text colors === 3

let _ =
      assert :
        joinTwo
          { first = "red"
          , second = "blue"
          ,
          }
        === "red-blue"

in  { colors, joinTwo }
