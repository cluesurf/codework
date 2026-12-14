#version 460 core

void recordSign(int n, inout int logBuf[4], inout int count) {
    if (n > 0) {
        logBuf[count++] = 1;  // pos
    } else if (n == 0) {
        logBuf[count++] = 0;  // zero
    } else {
        logBuf[count++] = -1; // neg
    }
}
