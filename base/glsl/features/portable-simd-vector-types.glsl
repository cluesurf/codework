#version 460 core

vec4 addSimdVectors() {
    vec4 a = vec4(1.0, 2.0, 3.0, 4.0);
    vec4 b = vec4(5.0, 6.0, 7.0, 8.0);
    return a + b; // vec4(6.0, 8.0, 10.0, 12.0)
}
