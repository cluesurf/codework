union FloatBits {
    float f;
    uint bits;
};

__kernel void untagged_unions_demo(__global uint *out) {
    if (get_global_id(0) == 0) {
        union FloatBits value;
        value.f = 1.0f;
        out[0] = value.bits;
        out[1] = (uint)sizeof(union FloatBits);
    }
}
