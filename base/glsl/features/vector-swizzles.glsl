#version 460 core

void swizzleDemo(out vec3 swapped, out vec4 updated) {
    vec4 color = vec4(1.0, 0.5, 0.25, 1.0);
    swapped = color.bgr;              // vec3(0.25, 0.5, 1.0)
    color.xy = vec2(0.0, 1.0);        // vec4(0.0, 1.0, 0.25, 1.0)
    updated = color;
}
