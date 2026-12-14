function sumUpTo (n : int) : int
    pre n >= 0
    var i : int := 0
    var total : int := 0
    loop
        invariant 0 <= i and i <= n and total = i * (i - 1) div 2
        exit when i = n
        total := total + i
        i := i + 1
    end loop
    assert total = n * (n - 1) div 2
    result total
end sumUpTo

put sumUpTo (6)
