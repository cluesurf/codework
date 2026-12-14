% $rat represents exact reduced rational numbers natively
tff(sum_rat_type, type, sum_rat: $rat).
tff(prod_rat_type, type, prod_rat: $rat).

tff(sum_rat_def, axiom, sum_rat = $sum(1/3, 1/6)).
tff(prod_rat_def, axiom, prod_rat = $product(2/3, 9/4)).

tff(exact_rationals_check, conjecture,
    sum_rat = 1/2 & prod_rat = 3/2 ).
