struct Header {
    uchar tag;
    uint id;
};

struct __attribute__((packed)) PackedHeader {
    uchar tag;
    uint id;
};

__kernel void packed_records_demo(__global ulong *out) {
    if (get_global_id(0) == 0) {
        out[0] = (ulong)sizeof(struct Header);
        out[1] = (ulong)sizeof(struct PackedHeader);
    }
}
