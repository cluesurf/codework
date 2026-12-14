terra swapPair() : {int, int}
    var a, b = 1, 2
    a, b = b, a
    return a, b
end

local res = swapPair()
print(res._0, res._1)
