func halvings(n)
    steps = 0
    while n > 1
        n = floor(n / 2)
        steps++
    end
    return steps

see halvings(1) + nl
see halvings(8) + nl
