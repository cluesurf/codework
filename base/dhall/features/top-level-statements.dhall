-- Every Dhall file is a single top-level expression with no main wrapper.
let total = 6 * 7

let _ = assert : total === 42

in  total
