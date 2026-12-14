-- Conditionals are expressions that evaluate directly to a value.
let parity
    : Natural -> Text
    = \(n : Natural) ->
        let label = if Natural/even n then "even" else "odd"
        in  label

let _ = assert : parity 4 === "even"

let _ = assert : parity 7 === "odd"

in  parity
