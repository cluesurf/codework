__kernel void volatile_access_demo(
    __global volatile uint *status_register,
    __global uint *reads
) {
    if (get_global_id(0) == 0) {
        *status_register = 0x1u;
        *status_register = 0x2u;
        reads[0] = *status_register;
        reads[1] = *status_register;
    }
}
