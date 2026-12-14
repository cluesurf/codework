#include <stdint.h>
#include <stdio.h>

#if defined(__x86_64__)
#define C_ABI_CALL __attribute__((sysv_abi))
#elif defined(__i386__)
#define C_ABI_CALL __attribute__((cdecl))
#elif defined(__arm__)
#define C_ABI_CALL __attribute__((pcs("aapcs")))
#else
#define C_ABI_CALL
#endif

typedef int32_t (C_ABI_CALL *BinaryOperation)(int32_t, int32_t);

static int32_t C_ABI_CALL addIntegers(int32_t left, int32_t right) {
    return left + right;
}

static int32_t invokeConsumer(BinaryOperation callback, int32_t left, int32_t right) {
    return callback(left, right);
}

int main(void) {
    printf("%d\n", invokeConsumer(addIntegers, 19, 23));
    return 0;
}
