type prototypes
FUNCTION long abs (long al_value) LIBRARY "msvcrt.dll"
end prototypes

public function string of_test_libc_abs ();
long ll_first = abs(-42)
long ll_second = abs(17)
RETURN String(ll_first) + "," + String(ll_second)
end function
