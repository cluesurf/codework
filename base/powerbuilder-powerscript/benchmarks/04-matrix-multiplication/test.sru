forward
global type n_test_harness from nonvisualobject
end type
end forward

global type n_test_harness from nonvisualobject
end type
global n_test_harness n_test_harness

forward prototypes
private function long of_tokenize (string as_raw, ref string as_tokens[])
public function string of_run (string as_args)
end prototypes

private function long of_tokenize (string as_raw, ref string as_tokens[]);
long ll_len, ll_i, ll_count = 0
string ls_cur = "", ls_ch
ll_len = Len(as_raw)
FOR ll_i = 1 TO ll_len
	ls_ch = Mid(as_raw, ll_i, 1)
	IF ls_ch = " " OR ls_ch = "~t" OR ls_ch = "~r" OR ls_ch = "~n" THEN
		IF Len(ls_cur) > 0 THEN
			ll_count += 1
			as_tokens[ll_count] = ls_cur
			ls_cur = ""
		END IF
	ELSE
		ls_cur += ls_ch
	END IF
NEXT
IF Len(ls_cur) > 0 THEN
	ll_count += 1
	as_tokens[ll_count] = ls_cur
END IF
return ll_count
end function

public function string of_run (string as_args);
n_codework ln_code
string ls_path = "", ls_rest, ls_tok, ls_raw = ""
string ls_tokens[]
double ld_a[], ld_b[]
double ld_trace, ld_sum, ld_c00, ld_cmid, ld_cnn
long ll_iters = 1, ll_sp, ll_fh, ll_n, ll_total, ll_i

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
	ELSEIF ls_path = "" AND Len(ls_tok) > 0 THEN
		ls_path = ls_tok
	END IF
LOOP

IF ll_iters < 1 THEN ll_iters = 1
ll_fh = FileOpen(ls_path, TextMode!, Read!)
IF ll_fh <= 0 THEN return ""
FileReadEx(ll_fh, ls_raw)
FileClose(ll_fh)

of_tokenize(ls_raw, ls_tokens)
ll_n = Long(ls_tokens[1])
ll_total = ll_n * ll_n
ld_a[ll_total] = 0.0
ld_b[ll_total] = 0.0
FOR ll_i = 1 TO ll_total
	ld_a[ll_i] = Double(ls_tokens[1 + ll_i])
NEXT
FOR ll_i = 1 TO ll_total
	ld_b[ll_i] = Double(ls_tokens[1 + ll_total + ll_i])
NEXT

ln_code = CREATE n_codework
FOR ll_i = 1 TO ll_iters
	ln_code.of_multiply_matrices(ll_n, ld_a, ld_b, ld_trace, ld_sum, ld_c00, ld_cmid, ld_cnn)
NEXT
DESTROY ln_code

return "size " + String(ll_n) + "~r~n" + &
	"trace " + String(ld_trace, "0.000000") + "~r~n" + &
	"sum " + String(ld_sum, "0.000000") + "~r~n" + &
	"corners " + String(ld_c00, "0.000000") + " " + String(ld_cmid, "0.000000") + " " + String(ld_cnn, "0.000000")
end function

on n_test_harness.create
call super::create
end on

on n_test_harness.destroy
call super::destroy
end on
