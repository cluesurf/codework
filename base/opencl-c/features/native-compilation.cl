// Compiled ahead of time to native device ISA or SPIR-V binary via clang -x cl.
__kernel void hello_native(void) {
    if (get_global_id(0) == 0) {
        printf("Hello, Ada!\n");
    }
}
