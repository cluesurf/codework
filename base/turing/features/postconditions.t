function absVal (x : int) r : int
    post r >= 0 and (r = x or r = -x)
    if x < 0 then
        result -x
    else
        result x
    end if
end absVal

put absVal (-9), " ", absVal (4)
