/* DTrace statically forbids unbounded loops and verifies bounded DIF paths */
BEGIN
{
    uint8_t *header = (uint8_t *)alloca(8);
    header[0] = 0x45;
    header[1] = 0x00;

    /* Straight-line bounds-checked read passes; while (x != 0) is rejected */
    this->version = header[0] >> 4;
    printf("version = %u\n", this->version);
    exit(0);
}
