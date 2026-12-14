local middle = { 2, 3, 4 }

terra flatArray() : int[5]
    return array(1, [middle], 5)
end

local xs = flatArray()
print(xs[0], xs[1], xs[2], xs[3], xs[4])
