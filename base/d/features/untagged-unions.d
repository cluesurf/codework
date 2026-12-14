import std.stdio : writefln, writeln;

union FloatBits {
    float f;
    uint bits;
}

void main() {
    FloatBits value;
    value.f = 1.0f;
    writefln("0x%08X", value.bits);
    writeln(FloatBits.sizeof);
}
