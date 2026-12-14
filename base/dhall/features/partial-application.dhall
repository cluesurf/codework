-- Fixing the first parameter returns a specialized unary function.
let formatTag
    : Text -> Text -> Text
    = \(prefix : Text) -> \(text : Text) -> prefix ++ text

let infoLog = formatTag "[info] "

let _ = assert : infoLog "ready" === "[info] ready"

in  { formatTag, infoLog }
