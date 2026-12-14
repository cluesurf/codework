mata:
void swap_values(real scalar left, real scalar right)
{
    real scalar saved
    saved = left
    left = right
    right = saved
}

alpha = 10
beta = 25
swap_values(alpha, beta)
alpha, beta
end
