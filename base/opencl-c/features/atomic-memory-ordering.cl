__kernel void producer(__global int *payload, __global atomic_int *ready) {
    if (get_global_id(0) == 0) {
        *payload = 42;
        atomic_store_explicit(ready, 1, memory_order_release, memory_scope_device);
    }
}

__kernel void consumer(__global const int *payload, __global atomic_int *ready, __global int *observed) {
    if (get_global_id(0) == 0) {
        while (atomic_load_explicit(ready, memory_order_acquire, memory_scope_device) == 0) {
        }
        *observed = *payload;
    }
}
