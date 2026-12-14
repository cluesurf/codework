// AngelScript uses the 'f' suffix for 32-bit float literals and typed declarations for fixed-width ints
void main() {
    uint8 small = 255;
    int64 wide = 1000;
    float ratio = 0.5f;
    double precise = 0.5;
    print(small + " " + wide + " " + ratio + " " + precise + "\n");
}
