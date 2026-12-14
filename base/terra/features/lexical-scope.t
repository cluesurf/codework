local base = 10

terra addBase(x : int) : int
    return x + base
end

terra caller() : int
    var base : int = 100
    return addBase(5)
end

print(caller())
