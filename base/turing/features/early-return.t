function firstEven (nums : array 1 .. * of int) : int
    for i : 1 .. upper (nums)
        if nums (i) mod 2 = 0 then
            result nums (i)
        end if
    end for
    result -1
end firstEven

var sample : array 1 .. 4 of int := init (3, 7, 8, 12)
put firstEven (sample)
