terra addOne(x : int) : int return x + 1 end
terra square(x : int) : int return x * x end

terra runPipeline() : int
    var ops : ({int} -> int)[2] = array(addOne, square)
    var value = 3
    for i = 0, 2 do
        value = ops[i](value)
    end
    return value
end

print(runPipeline())
