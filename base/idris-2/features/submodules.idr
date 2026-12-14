module Math

export
square : Int -> Int
square x = x * x

namespace Test
  export
  checkSquare : Bool
  checkSquare = square 5 == 25

-- Submodule namespaces (or hierarchical `Math.Test` files) stay isolated
-- from regular callers until explicitly referenced via `Math.Test.checkSquare`.
