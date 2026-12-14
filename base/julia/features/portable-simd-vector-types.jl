using SIMD

left = Vec{4, Float32}((1.0f0, 2.0f0, 3.0f0, 4.0f0))
right = Vec{4, Float32}((5.0f0, 6.0f0, 7.0f0, 8.0f0))
summed = left + right

println("SIMD sum -> ", Tuple(summed))
