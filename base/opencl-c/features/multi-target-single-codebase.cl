// One portable OpenCL C kernel compiles across GPU, CPU, DSP, and FPGA devices.
__kernel void greet(__global const char *name, const int name_len, __global char *out) {
    if (get_global_id(0) == 0) {
        __constant char *prefix = "Hello, ";
        int pos = 0;
        for (int i = 0; i < 7; ++i) {
            out[pos++] = prefix[i];
        }
        for (int i = 0; i < name_len; ++i) {
            out[pos++] = name[i];
        }
        out[pos++] = '!';
        out[pos] = '\0';
    }
}
