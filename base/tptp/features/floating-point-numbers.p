tff(circle_area_type, type, circle_area: $real > $real).
tff(pos_inf_type, type, pos_inf: $real).
tff(nan_val_type, type, nan_val: $real).

tff(circle_area_def, axiom,
    ![R: $real]: (circle_area(R) = $product(3.141592653589793, $product(R, R))) ).
tff(ieee_specials, axiom,
    $greater(pos_inf, 1.0e308) & ~ $lesseq(nan_val, nan_val) ).

tff(float_check, conjecture,
    $greater(circle_area(2.5), 19.63495) & $less(circle_area(2.5), 19.63496) ).
