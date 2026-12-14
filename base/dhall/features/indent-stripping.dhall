-- Double-single-quote literals strip the shared leading indentation prefix.
let poem
    : Text
    = ''
      first
        second''

let _ = assert : poem === "first\n  second"

in  poem
