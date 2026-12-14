#version 460 core

layout(std430, binding = 0) readonly restrict buffer InputBuffer {
    int inputValues[];
};

layout(std430, binding = 1) restrict buffer OutputBuffer {
    int outputValues[];
};

void addScaled(int scale, int length) {
    for (int i = 0; i < length; i++) {
        outputValues[i] += inputValues[i] * scale;
    }
}
