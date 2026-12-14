public function long of_halvings (long al_n);
long ll_steps = 0

DO WHILE al_n > 1
    al_n = al_n / 2
    ll_steps += 1
LOOP
RETURN ll_steps
end function
