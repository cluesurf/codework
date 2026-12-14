/* Compound assignment += updates the indexed slot in place */
BEGIN
{
    counts[0] = 10;
    counts[1] = 20;
    call_counter = 0;

    this->idx = ++call_counter;
    counts[this->idx] += 5;

    printf("counts[1] = %d, calls = %d\n", counts[1], call_counter);
    exit(0);
}
