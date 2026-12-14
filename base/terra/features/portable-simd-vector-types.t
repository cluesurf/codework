terra addVectors() : vector(float, 4)
    var a : vector(float, 4) = vector(1.0f, 2.0f, 3.0f, 4.0f)
    var b : vector(float, 4) = vector(5.0f, 6.0f, 7.0f, 8.0f)
    return a + b
end

local v = addVectors()
print(v[0], v[1], v[2], v[3])
