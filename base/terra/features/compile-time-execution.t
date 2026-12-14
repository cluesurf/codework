local function factorial(n)
    local acc = 1
    for i = 2, n do acc = acc * i end
    return acc
end

local fact6 = factorial(6)

terra getFactorial6() : int
    return [fact6]
end

print(getFactorial6())
