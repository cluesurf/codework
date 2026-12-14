mata:
real scalar circle_area(real scalar radius)
{
    return(3.141592653589793 * radius * radius)
}

circle_area(2.5)
// Division by zero and 0/0 produce Stata missing value (.)
1.0 / 0.0
0.0 / 0.0
missing(0.0 / 0.0)
end
