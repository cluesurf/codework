proc computeTotal*(a, b: cint): cint {.exportc: "math_sum_v1", cdecl.} =
  a + b

echo computeTotal(11, 9)
