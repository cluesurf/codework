terra push(log : &rawstring, idx : &int, label : rawstring)
    log[@idx] = label
    @idx = @idx + 1
end

terra runWithTrace(log : &rawstring) : int
    var idx = 0
    push(log, &idx, "open")
    defer push(log, &idx, "close")
    push(log, &idx, "work")
    return idx
end
