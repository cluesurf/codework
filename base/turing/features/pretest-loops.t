function halvings (startVal : int) : int
    var n : int := startVal
    var steps : int := 0
    loop
        exit when n <= 1
        n := n div 2
        steps := steps + 1
    end loop
    result steps
end halvings

put halvings (1), " ", halvings (16)
