static void log_here(void) {
    printf("%s:%d\n", __FILE__, __LINE__);
}

__kernel void source_location_demo(void) {
    if (get_global_id(0) == 0) {
        log_here();
    }
}
