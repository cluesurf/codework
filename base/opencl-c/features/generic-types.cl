typedef __constant char *cstr;

#define DEFINE_FIRST_OR_DEFAULT(T)                                               \
    static __attribute__((overloadable)) T first_or_default(                     \
        const T *items, int count, T fallback                                    \
    ) {                                                                          \
        return count > 0 ? items[0] : fallback;                                  \
    }

DEFINE_FIRST_OR_DEFAULT(int)
DEFINE_FIRST_OR_DEFAULT(cstr)

__kernel void generic_types_demo(__global int *out_num) {
    if (get_global_id(0) == 0) {
        int nums[2] = {10, 20};
        cstr empty[1] = {NULL};
        out_num[0] = first_or_default(nums, 2, 0);
        printf("%s\n", first_or_default(empty, 0, "none"));
    }
}
