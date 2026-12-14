// Compile freestanding with zero D runtime, GC, or libc imports:
// ldc2 -betterC -c -O2 freestanding-bare-metal-mode.d
extern (C) uint addMmio(uint a, uint b) pure nothrow @nogc @safe {
    return a + b;
}
