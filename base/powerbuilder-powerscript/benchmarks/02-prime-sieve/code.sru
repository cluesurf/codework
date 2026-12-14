forward
global type n_codework from nonvisualobject
end type
end forward

global type n_codework from nonvisualobject
end type
global n_codework n_codework

forward prototypes
public subroutine of_sieve_primes (long al_limit, ref longlong all_count, ref longlong all_last, ref longlong all_sum)
end prototypes

public subroutine of_sieve_primes (long al_limit, ref longlong all_count, ref longlong all_last, ref longlong all_sum);
boolean lb_is_prime[]
longlong ll_p, ll_m, ll_limit
long ll_n

all_count = 0
all_last = 0
all_sum = 0
IF al_limit < 2 THEN RETURN

lb_is_prime[al_limit + 1] = FALSE
lb_is_prime[1] = FALSE
lb_is_prime[2] = FALSE
FOR ll_n = 2 TO al_limit
	lb_is_prime[ll_n + 1] = TRUE
NEXT

ll_limit = al_limit
ll_p = 2
DO WHILE ll_p * ll_p <= ll_limit
	IF lb_is_prime[Long(ll_p) + 1] THEN
		ll_m = ll_p * ll_p
		DO WHILE ll_m <= ll_limit
			lb_is_prime[Long(ll_m) + 1] = FALSE
			ll_m += ll_p
		LOOP
	END IF
	ll_p += 1
LOOP

FOR ll_n = 2 TO al_limit
	IF lb_is_prime[ll_n + 1] THEN
		all_count += 1
		all_last = ll_n
		all_sum += ll_n
	END IF
NEXT
end subroutine

on n_codework.create
call super::create
end on

on n_codework.destroy
call super::destroy
end on
