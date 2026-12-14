function sum_pair(integer a, integer b)
    integer left = a + 1
    integer right = b + 1
    return left + right
end function

printf(1, "%d\n", {sum_pair(4, 5)})
