-- Local bindings deduce Natural and List Double without explicit annotations.
let summarize
    : Natural
    = let count = 42
      let scores = [ 1.5, 2.5 ]
      in  count + List/length Double scores

let _ = assert : summarize === 44

in  summarize
