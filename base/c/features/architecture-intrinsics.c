#include <stdio.h>
#if defined(__aarch64__)
#include <arm_neon.h>
static void add_four_f32(const float a[4], const float b[4], float out[4]) {
    vst1q_f32(out, vaddq_f32(vld1q_f32(a), vld1q_f32(b)));
}
#elif defined(__SSE__)
#include <xmmintrin.h>
static void add_four_f32(const float a[4], const float b[4], float out[4]) {
    _mm_storeu_ps(out, _mm_add_ps(_mm_loadu_ps(a), _mm_loadu_ps(b)));
}
#endif

int main(void) {
    float a[4] = {1.0f, 2.0f, 3.0f, 4.0f};
    float b[4] = {10.0f, 20.0f, 30.0f, 40.0f};
    float out[4];
    add_four_f32(a, b, out);
    printf("[%.1f, %.1f, %.1f, %.1f]\n", out[0], out[1], out[2], out[3]);
    return 0;
}
