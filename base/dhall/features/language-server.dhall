-- dhall-lsp-server provides hover types and go-to-definition over LSP.
-- Hovering on greet reports: greet : Text -> Text
let greet
    : Text -> Text
    = \(name : Text) -> "Hello, ${name}!"

let _ = assert : greet "Ada" === "Hello, Ada!"

in  greet
