#version 460 core

#ifdef VERTEX_SHADER
layout(location = 0) in vec2 aPosition;
void main() {
    gl_Position = vec4(aPosition, 0.0, 1.0);
}
#endif

#ifdef FRAGMENT_SHADER
layout(location = 0) out vec4 fragColor;
void main() {
    fragColor = vec4(1.0, 0.5, 0.0, 1.0);
}
#endif
