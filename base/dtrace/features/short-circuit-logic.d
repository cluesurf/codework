/* Short-circuit && and || guard division and skip right-hand side effects */
BEGIN
{
    this->divisor = 0;
    this->dividend = 10;
    probe_count = 0;

    this->safe_divides = (this->divisor != 0) && ((this->dividend % this->divisor) == 0);
    this->short_or = 1 || (++probe_count > 0);

    printf("safe=%d short_or=%d probe_count=%d\n",
        this->safe_divides, this->short_or, probe_count);
    exit(0);
}
