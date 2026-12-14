__kernel void immutable_bindings_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        const int port = 8080;
        int next_port = port + 1;
        // port = 9090; // Compile-time error: cannot assign to const-qualified variable.
        out[0] = next_port;
    }
}
