public function long of_parallel_sum ();
n_sum_worker lnv_left, lnv_right
long ll_part1[] = {1, 2, 3}
long ll_part2[] = {4, 5, 6}

SharedObjectRegister("n_sum_worker", "sum_left")
SharedObjectRegister("n_sum_worker", "sum_right")
SharedObjectGet("sum_left", lnv_left)
SharedObjectGet("sum_right", lnv_right)
lnv_left.POST of_compute(ll_part1)
lnv_right.POST of_compute(ll_part2)
RETURN lnv_left.of_join() + lnv_right.of_join()
end function
