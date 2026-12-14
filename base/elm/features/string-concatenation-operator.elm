module StringConcatenationOperator exposing (fullName, versionTag)


first : String
first =
    "Ada"


last : String
last =
    "Lovelace"


fullName : String
fullName =
    first ++ " " ++ last


versionTag : String
versionTag =
    "v" ++ "2"
