#include <nvtx3/nvToolsExt.h>
#include <cstdio>

// Profile with NVIDIA Nsight Systems: nsys profile ./integrated-profiler-and-tracer
long long fib(int n) {
    if (n <= 1) {
        return n;
    }
    return fib(n - 1) + fib(n - 2);
}

int main() {
    nvtxRangePushA("fib");
    long long result = fib(30);
    nvtxRangePop();
    std::printf("fib(30)=%lld\n", result);
    return 0;
}
