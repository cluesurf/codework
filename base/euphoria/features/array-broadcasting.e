sequence matrix = {{1, 2}, {3, 4}}
sequence bias = {10, 20}
sequence shifted = matrix + repeat(bias, length(matrix))

printf(1, "{{%d, %d}, {%d, %d}}\n", {
    shifted[1][1], shifted[1][2],
    shifted[2][1], shifted[2][2]
})
