#include <stddef.h>
#include <stdio.h>

static int first_int(const int *items, size_t len, int fallback) {
    return len > 0 ? items[0] : fallback;
}

static const char *first_str(const char *const *items, size_t len, const char *fallback) {
    return len > 0 ? items[0] : fallback;
}

#define first_or_default(items, len, fallback) _Generic((fallback), \
    int: first_int,                                                 \
    const char *: first_str,                                        \
    char *: first_str                                               \
)((items), (len), (fallback))

int main(void) {
    int nums[] = {10, 20};
    const char *const *empty = NULL;
    printf("%d %s\n", first_or_default(nums, 2, 0), first_or_default(empty, 0, "none"));
    return 0;
}
