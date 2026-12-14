local swap = macro(function(a, b)
    return quote
        var temp = a
        a = b
        b = temp
    end
end)

terra testSwap() : {int, int}
    var temp, other = 1, 2
    swap(temp, other)
    return temp, other
end

print(testSwap())
