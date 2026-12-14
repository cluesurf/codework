#version 460 core
#extension GL_EXT_shader_explicit_arithmetic_types_float16 : require

void halfFloatOps() {
    float16_t a = float16_t(1.5);
    float16_t b = float16_t(2.25);
    float16_t sum = a + b;               // 3.75 in 16-bit binary16 (2 bytes)
    float16_t quantized = float16_t(1000.5);
    bool matched = (sum == float16_t(3.75)) && (quantized == float16_t(1000.5));
}
