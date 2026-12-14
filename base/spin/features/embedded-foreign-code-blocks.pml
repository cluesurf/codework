int result = 0;

proctype AddFast(int a; int b) {
  c_code {
    now.result = PAddFast->a + PAddFast->b;
  };
}

init {
  run AddFast(3, 4);
  (_nr_pr == 1);
  assert(result == 7)
}
