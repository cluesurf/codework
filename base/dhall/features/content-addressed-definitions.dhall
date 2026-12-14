-- Semantic hashing (dhall hash) hashes alpha-beta-eta normal forms,
-- so renaming local helpers leaves quad's content hash unchanged.
let quad
    : Natural -> Natural
    = let double = \(x : Natural) -> x * 2
      in  \(x : Natural) -> double (double x)

let quadAfterRename
    : Natural -> Natural
    = let timesTwo = \(x : Natural) -> x * 2
      in  \(x : Natural) -> timesTwo (timesTwo x)

let _ = assert : quad === quadAfterRename

let _ = assert : quad 5 === 20

in  { quad, quadAfterRename }
