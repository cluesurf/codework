#version 460 core

// GLSL expands __FILE__ to the source string index and __LINE__ to the line number
ivec2 logHere() {
    return ivec2(__FILE__, __LINE__);
}

void main() {
    ivec2 loc = logHere();
}
