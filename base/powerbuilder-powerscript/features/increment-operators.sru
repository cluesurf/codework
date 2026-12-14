public function string of_increment_demo ();
long ll_counter = 5
long ll_before, ll_after

ll_before = ll_counter
ll_counter++
ll_counter++
ll_after = ll_counter
// before = 5, after = 7, final counter = 7
RETURN String(ll_before) + "," + String(ll_after) + "," + String(ll_counter)
end function
