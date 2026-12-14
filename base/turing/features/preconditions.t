function safeDiv (a, b : int) : int
    pre b not= 0
    result a div b
end safeDiv

var divisor : int := 5
if divisor not= 0 then
    put safeDiv (40, divisor)
end if
