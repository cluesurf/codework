/* Bitwise AND, OR, XOR, and 4-bit masked NOT */
BEGIN
{
    uint8_t mask_a = 0x0C; /* 1100 */
    uint8_t mask_b = 0x0A; /* 1010 */

    printf("and=%u or=%u xor=%u not=%u\n",
        mask_a & mask_b,
        mask_a | mask_b,
        mask_a ^ mask_b,
        (~mask_a) & 0x0F);
    exit(0);
}
