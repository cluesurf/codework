// Compile with `faust -vec -vs 4` to generate portable SIMD loops (SSE, AVX, NEON, Wasm).
// Four parallel float lanes added elementwise: [1, 2, 3, 4] + [5, 6, 7, 8] -> [6, 8, 10, 12].
vectorA = (1.0, 2.0, 3.0, 4.0);
vectorB = (5.0, 6.0, 7.0, 8.0);

interleave4 = route(8, 8, 1, 1, 5, 2, 2, 3, 6, 4, 3, 5, 7, 6, 4, 7, 8, 8);
addVector4 = interleave4 : par(i, 4, +);

process = (vectorA, vectorB) : addVector4;
