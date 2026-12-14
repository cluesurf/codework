#version 460 core

layout(location = 0) in vec2 vUv;
layout(location = 0) out vec4 fragColor;

vec2 computeGradient(vec2 uv) {
    float dx = dFdx(uv.x);
    float dy = dFdy(uv.y);
    return vec2(abs(dx), abs(dy));
}

void main() {
    fragColor = vec4(computeGradient(vUv), 0.0, 1.0);
}
