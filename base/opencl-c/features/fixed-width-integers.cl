__kernel void fixed_width_demo(__global ulong *out) {
    if (get_global_id(0) == 0) {
        char small = 127;
        ushort port = 65535;
        long counter = 1000000000000L;
        out[0] = (ulong)sizeof(small);
        out[1] = (ulong)sizeof(port);
        out[2] = (ulong)sizeof(counter);
        out[3] = (ulong)small + (ulong)port + (ulong)counter;
    }
}
