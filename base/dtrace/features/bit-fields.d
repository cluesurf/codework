/* Packed bit-field struct with version, priority, and active bits */
struct PacketFlags {
    uint8_t version : 3;
    uint8_t priority : 2;
    uint8_t active : 1;
};

struct PacketFlags flags;

BEGIN
{
    flags.version = 5;
    flags.priority = 3;
    flags.active = 1;

    printf("v=%u p=%u a=%u size=%dB\n",
        flags.version, flags.priority, flags.active, sizeof(flags));
    exit(0);
}
