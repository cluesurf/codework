public subroutine of_swap_values (ref long al_left, ref long al_right);
long ll_temp

ll_temp = al_left
al_left = al_right
al_right = ll_temp
end subroutine

long ll_alpha = 10, ll_beta = 25
of_swap_values(ll_alpha, ll_beta)
