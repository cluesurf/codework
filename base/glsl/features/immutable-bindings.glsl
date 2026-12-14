#version 460 core

int nextPortValue() {
    const int port = 8080;
    int nextPort = port + 1;
    // port = 9090; // compile error: cannot assign to const variable
    return nextPort; // 8081
}
