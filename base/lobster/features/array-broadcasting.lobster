// Broadcast a 2-lane row bias across each row of a 2x2 matrix
import vec

let matrix = [int2 { 1, 2 }, int2 { 3, 4 }]
let bias = int2 { 10, 20 }
let result = map(matrix) row: row + bias

assert result[0] == int2 { 11, 22 } and result[1] == int2 { 13, 24 }
print(result)
