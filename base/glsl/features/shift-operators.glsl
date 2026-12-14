#version 460 core

void shiftDemo(out int leftVal, out int arithRight, out uint logicRight) {
    leftVal = 3 << 2;               // 12
    arithRight = (-16) >> 2;        // -4 (sign-preserving)
    logicRight = uint(-16) >> 2u;   // 1073741820u (zero-filling)
}
