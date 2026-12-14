mata:
real scalar clamp(real scalar value, real scalar low, real scalar high)
{
    if (value < low) {
        return(low)
    } else if (value > high) {
        return(high)
    } else {
        return(value)
    }
}

clamp(-5, 0, 10)
clamp(42, 0, 10)
clamp(7, 0, 10)
end
