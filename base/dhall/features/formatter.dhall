-- Format canonically in place with: dhall format --inplace formatter.dhall
let greet
    : Text -> Text
    = \(name : Text) -> "Hello, ${name}!"

let _ = assert : greet "Ada" === "Hello, Ada!"

in  greet
