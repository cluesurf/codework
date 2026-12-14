-- Interactive session with `dhall repl`:
-- ⊢ :let x = 21
-- ⊢ x * 2
-- 42
let x = 21

let result = x * 2

let _ = assert : result === 42

in  { x, result }
