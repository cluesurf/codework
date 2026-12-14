// Built-in 4-lane float4 vector arithmetic compiles to inline SIMD ops
import vec

let a = float4 { 1.0, 2.0, 3.0, 4.0 }
let b = float4 { 5.0, 6.0, 7.0, 8.0 }
let sum = a + b

assert sum == float4 { 6.0, 8.0, 10.0, 12.0 }
print(sum)
