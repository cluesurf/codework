import std/macros

macro doubleResult(fn: untyped): untyped =
  fn.expectKind(nnkProcDef)
  let originalBody = fn.body
  fn.body = quote do:
    (block: `originalBody`) * 2
  result = fn

proc add(a, b: int): int {.doubleResult.} =
  a + b

echo add(3, 4)
echo add(5, 0)
