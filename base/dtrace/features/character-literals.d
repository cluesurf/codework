/* Single-character literal evaluates to its numeric code point */
BEGIN
{
    char letter = 'A';
    uint32_t omega = 0x03A9;

    printf("'%c' = %d, omega = U+%04X (%u)\n", letter, letter, omega, omega);
    exit(0);
}
