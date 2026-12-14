import std/macros

macro scaledExpr(x: untyped): untyped =
  const scale = 3
  let factor = newLit(scale)
  result = quote do:
    `factor` * `x`
  echo result.repr

let x = 5
echo scaledExpr(x)
