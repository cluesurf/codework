-- Text literals decode both BMP (\uXXXX) and astral (\u{XXXXX}) scalar escapes.
let badge
    : Text
    = "\u03BB \u{1F680}"

let scalars
    : List Natural
    = [ 0x03BB, 0x0020, 0x1F680 ]

let _ = assert : badge === "λ 🚀"

let _ = assert : List/length Natural scalars === 3

in  { badge, scalars }
