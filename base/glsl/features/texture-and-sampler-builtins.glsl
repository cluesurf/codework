#version 460 core

layout(set = 0, binding = 0) uniform texture2D albedoTexture;
layout(set = 0, binding = 1) uniform sampler linearSampler;
layout(location = 0) out vec4 fragColor;

vec4 sampleAlbedo(vec2 uv) {
    return texture(sampler2D(albedoTexture, linearSampler), uv);
}

void main() {
    fragColor = sampleAlbedo(vec2(0.5, 0.5));
}
