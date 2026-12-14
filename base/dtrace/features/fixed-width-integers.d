/* Fixed-width integer types with exact guaranteed byte sizes */
BEGIN
{
    int8_t small = 127;
    uint16_t port = 65535;
    int64_t counter = 1000000000000LL;

    printf("int8_t=%d (%dB) uint16_t=%u (%dB) int64_t=%lld (%dB)\n",
        small, sizeof(small),
        port, sizeof(port),
        counter, sizeof(counter));
    exit(0);
}
