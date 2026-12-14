using SparseArrays

# 1-based coordinates corresponding to 0-based (0, 1), (2, 3), and (3, 0)
matrix = sparse([1, 3, 4], [2, 4, 1], [5, 7, 2], 4, 4)

function sparse_sum_and_count(sparse_matrix::SparseMatrixCSC)
    rows = rowvals(sparse_matrix)
    values = nonzeros(sparse_matrix)
    total = 0
    visited = 0
    for column in 1:size(sparse_matrix, 2)
        for index in nzrange(sparse_matrix, column)
            _row = rows[index]
            total += values[index]
            visited += 1
        end
    end
    return (total, visited)
end

total, visited = sparse_sum_and_count(matrix)
println("sparse_sum -> ", total)
println("visited_entries -> ", visited, " (out of ", length(matrix), " cells)")
