/* Predicated clauses compile to verified acyclic DIF control flow */
syscall::read:entry
/arg2 > 0/
{
    if (arg2 > 4096) {
        @large[execname] = count();
    } else {
        @small[execname] = count();
    }
}
