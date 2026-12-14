public function string of_prime_bounds ();
long ll_primes[] = {2, 3, 5, 7, 11}
long ll_len = UpperBound(ll_primes)

RETURN String(ll_len) + "," + String(ll_primes[1]) + "," + String(ll_primes[ll_len])
end function
