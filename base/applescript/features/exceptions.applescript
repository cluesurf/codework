on parsePositive(inputText)
    set n to inputText as integer
    if n <= 0 then
        error "Expected positive integer"
    end if
    return n
end parsePositive

on safeParse(inputText)
    try
        return parsePositive(inputText)
    on error
        return 0
    end try
end safeParse

return {safeParse("-4"), safeParse("12")}
