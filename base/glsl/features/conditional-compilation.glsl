#version 460 core

#ifdef TARGET_WINDOWS
int platformSep() {
    return 92; // backslash
}
#else
int platformSep() {
    return 47; // forward slash
}
#endif

void main() {
    int sep = platformSep();
}
