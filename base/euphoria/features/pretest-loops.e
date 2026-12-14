function halvings(integer n)
    integer count = 0
    while n > 1 do
        n = floor(n / 2)
        count += 1
    end while
    return count
end function

printf(1, "halvings(1)=%d halvings(16)=%d\n", {
    halvings(1), halvings(16)
})
