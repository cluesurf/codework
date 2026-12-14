terra recordSign(n : int, log : &rawstring, count : &int)
    if n > 0 then
        log[@count] = "pos"
    elseif n == 0 then
        log[@count] = "zero"
    else
        log[@count] = "neg"
    end
    @count = @count + 1
end

terra demo() : int
    var log : rawstring[3]
    var count = 0
    recordSign(5, log, &count)
    recordSign(0, log, &count)
    recordSign(-3, log, &count)
    return count
end
print(demo())
