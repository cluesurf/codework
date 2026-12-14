mata:
probe_count = 0

real scalar probe_side_effect()
{
    external probe_count
    probe_count = probe_count + 1
    return(1)
}

real scalar safe_divides(real scalar divisor, real scalar dividend)
{
    if (divisor != 0 & mod(dividend, divisor) == 0) return(1)
    return(0)
}

safe_divides(0, 10)
if (1 | probe_side_effect()) probe_count
end
