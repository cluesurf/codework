#include <array>
#include <iostream>
#if defined(__aarch64__)
#include <arm_neon.h>
#elif defined(__x86_64__)
#include <xmmintrin.h>
#endif

std::array<float, 4> add_four_f32(const std::array<float, 4>& a, const std::array<float, 4>& b) {
    std::array<float, 4> out{};
#if defined(__aarch64__)
    vst1q_f32(out.data(), vaddq_f32(vld1q_f32(a.data()), vld1q_f32(b.data())));
#elif defined(__x86_64__)
    _mm_storeu_ps(out.data(), _mm_add_ps(_mm_loadu_ps(a.data()), _mm_loadu_ps(b.data())));
#else
    for (int i = 0; i < 4; ++i) out[i] = a[i] + b[i];
#endif
    return out;
}

int main() {
    auto sum = add_four_f32({1, 2, 3, 4}, {10, 20, 30, 40});
    std::cout << sum[0] << ' ' << sum[1] << ' ' << sum[2] << ' ' << sum[3] << '\n';
}
