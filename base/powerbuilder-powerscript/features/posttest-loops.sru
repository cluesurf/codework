public function long of_count_digits (long al_n);
long ll_digits = 0

DO
    al_n = al_n / 10
    ll_digits += 1
LOOP WHILE al_n > 0
RETURN ll_digits
end function
