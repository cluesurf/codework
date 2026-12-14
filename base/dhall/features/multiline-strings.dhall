-- Multiline literals preserve embedded line breaks without manual escapes.
let address
    : Text
    = ''
      Line 1
      Line 2''

let _ = assert : address === "Line 1\nLine 2"

in  address
