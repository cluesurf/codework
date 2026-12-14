function swap_and_scale(integer left, integer right, integer factor)
    return {right * factor, left * factor}
end function

integer a = 3
integer b = 7
sequence pair = swap_and_scale(a, b, 2)
a = pair[1]
b = pair[2]
printf(1, "a=%d b=%d\n", {a, b})
