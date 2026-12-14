terra sumStep(n : int64) : int64
    var acc : int64 = 0
    for i = 1, n + 1 do
        acc = acc + i
    end
    return acc
end

sumStep:compile()
print(sumStep(100000))
