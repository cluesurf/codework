/* Left shift, signed arithmetic right shift, and unsigned logical right shift */
BEGIN
{
    int32_t neg = -16;
    uint32_t uneg = (uint32_t)neg;

    printf("left=%d arith_right=%d logical_right=%u\n",
        3 << 2,
        neg >> 2,
        uneg >> 2);
    exit(0);
}
