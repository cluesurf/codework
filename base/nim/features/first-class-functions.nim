type IntOp = proc(x: int): int {.nimcall.}

proc addOne(x: int): int = x + 1
proc square(x: int): int = x * x

proc applyAll(ops: openArray[IntOp], value: int): int =
  result = value
  for op in ops:
    result = op(result)

let pipeline: seq[IntOp] = @[addOne, square]
echo applyAll(pipeline, 3)
