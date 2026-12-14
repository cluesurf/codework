type BinaryCProc = proc(left, right: cint): cint {.cdecl.}

proc addIntegers(left, right: cint): cint {.cdecl.} =
  left + right

proc invokeCallback(fn: BinaryCProc, a, b: cint): cint =
  fn(a, b)

echo invokeCallback(addIntegers, 19, 23)
