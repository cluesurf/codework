// OpenCL C pairs host buffers with device-side pool libraries for manual free.
static __global int *pool_alloc4(__global int *arena, __global int *in_use) {
    if (*in_use != 0) {
        return NULL;
    }
    *in_use = 1;
    return arena;
}

static void pool_free4(__global int **ptr, __global int *in_use) {
    if (*ptr != NULL) {
        *in_use = 0;
        *ptr = NULL;
    }
}

__kernel void manual_dealloc_demo(__global int *arena, __global int *in_use, __global int *out) {
    if (get_global_id(0) == 0) {
        __global int *nums = pool_alloc4(arena, in_use);
        nums[0] = 5; nums[1] = 10; nums[2] = 15; nums[3] = 20;
        int sum = nums[0] + nums[1] + nums[2] + nums[3];
        pool_free4(&nums, in_use);
        out[0] = sum;
        out[1] = (nums == NULL && *in_use == 0) ? 1 : 0;
    }
}
