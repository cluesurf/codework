__kernel void produce(write_only pipe int send_only) {
    if (get_global_id(0) == 0) {
        int value = 42;
        write_pipe(send_only, &value);
        // read_pipe(send_only, &value); // Compile-time error: write_only pipe.
    }
}

__kernel void consume(read_only pipe int recv_only, __global int *out) {
    if (get_global_id(0) == 0) {
        int value = 0;
        if (read_pipe(recv_only, &value) == 0) {
            out[0] = value;
        }
    }
}
