#version 460 core

ivec3 incrementDemo() {
    int counter = 5;
    int before = counter++; // 5, counter becomes 6
    int after = ++counter;  // 7, counter becomes 7
    return ivec3(before, after, counter);
}
