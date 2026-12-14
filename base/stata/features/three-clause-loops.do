mata:
real scalar sum_powers()
{
    real scalar x, total
    total = 0
    for (x = 1; x < 100; x = x * 2) {
        total = total + x
    }
    return(total)
}

sum_powers()
end
