mata:
real scalar add_base(real scalar x)
{
    real scalar base
    base = 10
    return(x + base)
}

real scalar run_caller()
{
    real scalar base
    base = 100
    return(add_base(5))
}

run_caller()
end
