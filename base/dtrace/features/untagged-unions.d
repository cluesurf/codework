/* Untagged union overlaying 32-bit float and uint32_t bit pattern */
union FloatBits {
    float f;
    uint32_t bits;
};

union FloatBits sample;

BEGIN
{
    sample.bits = 0x3F800000;
    printf("size=%dB bits=0x%08X\n", sizeof(sample), sample.bits);
    exit(0);
}
