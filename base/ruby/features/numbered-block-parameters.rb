shifted = [10, 20, 30].map { _1 + 5 }
sorted = [["b", 2], ["a", 1], ["c", 3]].sort { _1[1] <=> _2[1] }
product = [2, 3, 4].reduce { _1 * _2 }

p shifted
p sorted
puts product
