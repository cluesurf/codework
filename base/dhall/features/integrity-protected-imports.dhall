-- Semantic sha256 hashes verify imported expressions before evaluation.
-- Any behavioral change to ./constants.dhall triggers an integrity mismatch.
let expectedValue
    : Natural
    = ./constants.dhall sha256:6b86b273ff34fce19d6b804eff5a3f5747ada4eaa22f1d49c01e52ddb7875b4b
      ? 42

let _ = assert : expectedValue === 42

in  expectedValue
