#include "code.pml"

proctype monitor() {
  do
  :: assert(!(in_cs[0] && in_cs[1]))
  :: (_nr_pr == 1) -> break
  od
}

init {
  atomic {
    run worker(0);
    run worker(1);
    run monitor()
  }
}
