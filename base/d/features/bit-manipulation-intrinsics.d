import core.bitop : bsr, popcnt, rol;
import std.stdio : writefln;
import std.typecons : Tuple, tuple;

Tuple!(int, int, uint) inspectBits(uint value) {
    int ones = popcnt(value);
    int leadingZeros = value == 0 ? 32 : 31 - bsr(value);
    uint rotated = rol(value, 4);
    return tuple(ones, leadingZeros, rotated);
}

void main() {
    auto bits = inspectBits(0x000000F5u);
    writefln("popcount=%d leadingZeros=%d rotateLeft4=0x%08X", bits[0], bits[1], bits[2]);
}
