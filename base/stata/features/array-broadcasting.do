mata:
M = (1, 2 \ 3, 4)
bias = (10, 20)
// Colon operator :+ broadcasts row vector bias across all rows
result = M :+ bias
result
end
