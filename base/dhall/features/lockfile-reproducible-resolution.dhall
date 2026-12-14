-- Pin transitive imports in place with: dhall freeze --inplace package.dhall
-- Every frozen import carries an exact sha256 semantic integrity hash.
let helper
    : { version : Text, add : Natural -> Natural -> Natural }
    = ./helper.dhall sha256:4e07408562bedb8b60ce05c1decfe3ad16b72230967de01f640b7e4729b49fce
      ? { version = "1.0.0", add = \(a : Natural) -> \(b : Natural) -> a + b }

let _ = assert : helper.add 20 22 === 42

in  helper
