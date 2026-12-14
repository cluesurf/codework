__kernel void send_buffered(write_only pipe int ch, __global int *ok) {
    if (get_global_id(0) == 0 && get_pipe_max_packets(ch) >= 2) {
        int first = 10;
        int second = 20;
        int s1 = write_pipe(ch, &first);
        int s2 = write_pipe(ch, &second);
        ok[0] = (s1 == 0 && s2 == 0) ? 1 : 0;
    }
}

__kernel void drain_buffered(read_only pipe int ch, __global int *out) {
    if (get_global_id(0) == 0) {
        int a = 0;
        int b = 0;
        read_pipe(ch, &a);
        read_pipe(ch, &b);
        out[0] = a;
        out[1] = b;
    }
}
