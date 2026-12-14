#version 460 core
#extension GL_ARB_gpu_shader_int64 : require

layout(std430, binding = 0) buffer CacheLineCounters {
    layout(align = 64) int64_t count;
    layout(align = 64) int64_t nextCount;
} counters;

void bumpCounter() {
    counters.count += int64_t(1);
}
