forward
global type n_test_harness from nonvisualobject
end type
end forward

global type n_test_harness from nonvisualobject
end type
global n_test_harness n_test_harness

forward prototypes
public function string of_run (string as_args)
end prototypes

public function string of_run (string as_args);
n_codework ln_code
long ll_limit = 1000000
long ll_iters = 1
boolean lb_saw_limit = FALSE
string ls_rest, ls_tok
long ll_sp, ll_i
longlong ll_count, ll_last, ll_sum

ls_rest = Trim(as_args)
DO WHILE Len(ls_rest) > 0
	ll_sp = Pos(ls_rest, " ")
	IF ll_sp > 0 THEN
		ls_tok = Left(ls_rest, ll_sp - 1)
		ls_rest = Trim(Mid(ls_rest, ll_sp + 1))
	ELSE
		ls_tok = ls_rest
		ls_rest = ""
	END IF
	IF ls_tok = "--iterations" AND Len(ls_rest) > 0 THEN
		ll_sp = Pos(ls_rest, " ")
		IF ll_sp > 0 THEN
			ll_iters = Long(Left(ls_rest, ll_sp - 1))
			ls_rest = Trim(Mid(ls_rest, ll_sp + 1))
		ELSE
			ll_iters = Long(ls_rest)
			ls_rest = ""
		END IF
	ELSEIF NOT lb_saw_limit AND Len(ls_tok) > 0 THEN
		ll_limit = Long(ls_tok)
		lb_saw_limit = TRUE
	END IF
LOOP

IF ll_iters < 1 THEN ll_iters = 1
ln_code = CREATE n_codework
FOR ll_i = 1 TO ll_iters
	ln_code.of_sieve_primes(ll_limit, ll_count, ll_last, ll_sum)
NEXT
DESTROY ln_code

return String(ll_count) + " " + String(ll_last) + " " + String(ll_sum)
end function

on n_test_harness.create
call super::create
end on

on n_test_harness.destroy
call super::destroy
end on
