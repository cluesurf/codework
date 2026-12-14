terra sumSquares() : int
    var total = 0
    for i = 1, 6 do
        total = total + i * i
    end
    return total
end

print(sumSquares())
