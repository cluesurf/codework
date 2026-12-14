import std.stdio : writeln;

ulong addAsm(ulong a, ulong b) {
    version (D_InlineAsm_X86_64) {
        ulong result;
        asm {
            mov RAX, a;
            add RAX, b;
            mov result, RAX;
        }
        return result;
    } else {
        return a + b;
    }
}

void main() {
    writeln(addAsm(19, 23));
}
