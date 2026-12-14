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
string ls_path = ""
long ll_top_n = 10
long ll_iters = 1
long ll_pos_arg = 0
string ls_rest, ls_tok, ls_content = "", ls_out = ""
long ll_sp, ll_i, ll_fh, ll_out_len, ll_unique
longlong ll_total
string ls_out_words[]
long ll_out_counts[]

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
	ELSEIF Len(ls_tok) > 0 THEN
		ll_pos_arg += 1
		IF ll_pos_arg = 1 THEN ls_path = ls_tok
		IF ll_pos_arg = 2 THEN ll_top_n = Long(ls_tok)
	END IF
LOOP

IF ll_iters < 1 THEN ll_iters = 1
ll_fh = FileOpen(ls_path, TextMode!, Read!)
IF ll_fh > 0 THEN
	FileReadEx(ll_fh, ls_content)
	FileClose(ll_fh)
END IF

ln_code = CREATE n_codework
FOR ll_i = 1 TO ll_iters
	ln_code.of_count_words(ls_content, ll_top_n, ls_out_words, ll_out_counts, ll_out_len, ll_total, ll_unique)
NEXT
DESTROY ln_code

FOR ll_i = 1 TO ll_out_len
	ls_out += ls_out_words[ll_i] + " " + String(ll_out_counts[ll_i]) + "~r~n"
NEXT
ls_out += "total " + String(ll_total) + " unique " + String(ll_unique)
return ls_out
end function

on n_test_harness.create
call super::create
end on

on n_test_harness.destroy
call super::destroy
end on
