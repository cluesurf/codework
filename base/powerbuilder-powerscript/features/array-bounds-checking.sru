public function long of_read_at (long al_nums[], long al_index) throws runtimeerror;
// PowerScript arrays are 1-based; index 5 raises RuntimeError
RETURN al_nums[al_index + 1]
end function

long ll_nums[] = {10, 20, 30}
long ll_valid = of_read_at(ll_nums, 2)
