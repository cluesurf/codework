terra summarize() : int
    var count = 42
    var scores = array(1.5, 2.5)
    var len = [int](sizeof(scores) / sizeof(double))
    return count + len
end

print(summarize())
