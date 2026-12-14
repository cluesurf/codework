#version 460 core

// GLSL inout parameters use copy-in on call entry and copy-out on return
void clampAndDouble(inout float value) {
    if (value > 10.0) {
        value = 10.0;
    }
    value *= 2.0;
}

vec4 updateProperty(vec4 state) {
    clampAndDouble(state.x);
    return state; // for state.x = 14.0 -> state.x becomes 20.0
}
