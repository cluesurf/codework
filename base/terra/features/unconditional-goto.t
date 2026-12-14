terra process(ok1 : bool, ok2 : bool) : int
    var cleaned = 0
    if not ok1 then
        goto cleanup
    end
    if not ok2 then
        goto cleanup
    end
    cleaned = 10
::cleanup::
    return cleaned + 1
end

print(process(true, false), process(true, true))
