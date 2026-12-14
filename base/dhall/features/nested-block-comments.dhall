-- Nested block comments track delimiter depth cleanly.
let activeValue
    : Natural
    = {- Outer disabled block
         {- Inner disabled expression:
            let broken = 1 + "nope"
         -}
         still ignored inside the outer comment
      -}
      42

let _ = assert : activeValue === 42

in  activeValue
