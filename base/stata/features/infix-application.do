mata:
real scalar divides(real scalar a, real scalar b)
{
    return(mod(b, a) == 0)
}

// Evaluate divisibility via infix comparison and Mata helper
real scalar exact
exact = (mod(12, 3) == 0) & divides(3, 12)
exact
end
