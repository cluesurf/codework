% Statement-ending semicolons are optional at line boundaries
assert(sumPair(3, 4) == 9)
assert(sumPair(0, 0) == 2)

function total = sumPair(a, b)
    left = a + 1
    right = b + 1
    total = left + right
end
