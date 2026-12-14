#include <nvrtc.h>
#include <cstdio>
#include <vector>

const char* KERNEL_SOURCE = R"(
extern "C" __global__ void sum_step(long long n, long long* out) {
    long long total = 0;
    for (long long i = 1; i <= n; ++i) total += i;
    *out = total;
}
)";

int main() {
    nvrtcProgram program{};
    nvrtcCreateProgram(&program, KERNEL_SOURCE, "sum_step.cu", 0, nullptr, nullptr);
    nvrtcCompileProgram(program, 0, nullptr);
    std::size_t ptxSize = 0;
    nvrtcGetPTXSize(program, &ptxSize);
    std::vector<char> ptx(ptxSize);
    nvrtcGetPTX(program, ptx.data());
    nvrtcDestroyProgram(&program);
    std::printf("jit_ptx_bytes=%zu\n", ptxSize);
}
