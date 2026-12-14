__kernel void send_value(write_only pipe int channel) {
    if (get_global_id(0) == 0) {
        int message = 21;
        write_pipe(channel, &message);
    }
}

__kernel void receive_and_double(read_only pipe int channel, __global int *out) {
    if (get_global_id(0) == 0) {
        int received = 0;
        if (read_pipe(channel, &received) == 0) {
            out[0] = received * 2;
        }
    }
}
