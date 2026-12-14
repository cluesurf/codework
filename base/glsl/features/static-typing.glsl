#version 460 core

layout(std430, binding = 0) writeonly buffer Result {
    int total;
};

int lineTotal(int unitPrice, int quantity) {
    return unitPrice * quantity;
}

void main() {
    total = lineTotal(15, 3); // 45; passing a float or vec2 is a compile error
}
