// Analyze worst-case stack usage: cc -fstack-usage -O2 -c static-stack-bound-analysis.c
#include <stdint.h>

static uint32_t filter_sample(uint32_t raw) {
    uint8_t scratch[32];
    uint32_t acc = raw;
    for (int i = 0; i < 32; i++) {
        scratch[i] = (uint8_t)(raw + (uint32_t)i);
        acc += scratch[i];
    }
    return acc;
}

uint32_t sensor_step(uint32_t seed) {
    uint8_t window[64];
    uint32_t total = 0;
    for (int i = 0; i < 64; i++) {
        window[i] = (uint8_t)(seed ^ (uint32_t)i);
        total += window[i];
    }
    return filter_sample(total);
}
