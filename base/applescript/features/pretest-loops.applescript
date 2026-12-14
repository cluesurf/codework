on halvings(n)
    set steps to 0
    repeat while n > 1
        set n to n div 2
        set steps to steps + 1
    end repeat
    return steps
end halvings

return {halvings(1), halvings(16)}
