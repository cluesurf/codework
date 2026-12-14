-- The dedicated ++ operator concatenates Text without overloading +.
let concatThree
    : Text -> Text -> Text -> Text
    = \(a : Text) -> \(b : Text) -> \(c : Text) -> a ++ b ++ c

let first = "Ada"

let last = "Lovelace"

let fullName = first ++ " " ++ last

let _ = assert : fullName === "Ada Lovelace"

let _ = assert : concatThree "Ada" " " "Lovelace" === "Ada Lovelace"

let _ = assert : "v" ++ "2" === "v2"

in  { fullName, version = "v" ++ "2" }
