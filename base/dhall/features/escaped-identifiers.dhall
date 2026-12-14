-- Backticks let reserved keywords serve as ordinary bindings and labels.
let readEscaped
    : Text
    = let `Type` = "widget"
      let `let` = `Type`
      in  `let`

let _ = assert : readEscaped === "widget"

in  readEscaped
