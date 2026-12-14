// Instance counter tracks how many times of_get_index runs
long il_call_counter = 0

public function long of_get_index ();
il_call_counter += 1
RETURN 2
end function

public subroutine of_bump_slot (ref long al_counts[]);
al_counts[of_get_index()] += 5
end subroutine
