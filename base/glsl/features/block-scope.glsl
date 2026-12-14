#version 460 core

ivec2 blockScopeDemo() {
    int total = 10;
    int innerTotal = 0;
    {
        int total = 25;
        innerTotal = total;
    }
    return ivec2(innerTotal, total); // (25, 10)
}
