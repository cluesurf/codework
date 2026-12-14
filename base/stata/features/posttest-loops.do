mata:
real scalar count_digits(real scalar n)
{
    real scalar digits
    digits = 0
    do {
        digits = digits + 1
        n = floor(n / 10)
    } while (n > 0)
    return(digits)
}

count_digits(0)
count_digits(1234)
end
