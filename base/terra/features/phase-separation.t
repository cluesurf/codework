local offset = 10

local addCompileOffset = macro(function(x)
    return `x + [offset]
end)

terra demo() : {int, int}
    var offset : int = 1
    return addCompileOffset(5), offset
end

print(demo())
