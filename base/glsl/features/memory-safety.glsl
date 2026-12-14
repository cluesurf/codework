#version 460 core

// GLSL forbids raw pointers and heap allocation; arrays pass by value without GC
int sumSlice(const int values[4]) {
    int acc = 0;
    for (int i = 0; i < 4; i++) {
        acc += values[i];
    }
    return acc;
}

int demoSafeOwnership() {
    int data[4] = int[4](2, 4, 6, 8);
    int before = sumSlice(data); // read-only copy
    data[0] += 10;               // mutate owned local array afterward
    return before + data[0];     // 32
}
