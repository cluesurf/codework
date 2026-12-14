// Instance-level base visible to of_add_base
long il_base = 10

public function long of_add_base (long al_x);
RETURN al_x + il_base
end function

public function long of_call_with_local ();
long il_base = 100
// of_add_base reads the enclosing object's il_base (10), returning 15
RETURN of_add_base(5)
end function
