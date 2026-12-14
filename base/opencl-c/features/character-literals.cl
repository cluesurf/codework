__kernel void character_literals_demo(__global uint *out) {
    if (get_global_id(0) == 0) {
        char letter = 'A';
        ushort omega = 0x03A9; // Unicode scalar U+03A9 ('Omega')
        out[0] = (uint)(uchar)letter;
        out[1] = (uint)omega;
    }
}
