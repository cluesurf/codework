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
long ll_iters = 1
long ll_i
long ll_pos
string ls_msg = ""

ll_pos = Pos(as_args, "--iterations ")
IF ll_pos > 0 THEN
	ll_iters = Long(Trim(Mid(as_args, ll_pos + 13)))
	IF ll_iters < 1 THEN ll_iters = 1
END IF

ln_code = CREATE n_codework
FOR ll_i = 1 TO ll_iters
	ls_msg = ln_code.of_hello_world()
NEXT
DESTROY ln_code

return ls_msg
end function

on n_test_harness.create
call super::create
end on

on n_test_harness.destroy
call super::destroy
end on
