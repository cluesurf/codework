function count_digits(integer n)
    integer digits = 0
    loop do
        n = floor(n / 10)
        digits += 1
    until n = 0
    return digits
end function

printf(1, "0->%d 4096->%d\n", {
    count_digits(0), count_digits(4096)
})
