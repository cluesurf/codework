-- Interpret directly with zero build artifacts: dhall text --file hello.dhall
let message
    : Text
    = "Hello, Ada!"

let _ = assert : message === "Hello, Ada!"

in  message
