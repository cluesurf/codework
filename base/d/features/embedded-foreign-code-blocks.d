import std.stdio : writeln;

int addFast(int a, int b) {
    version (D_InlineAsm_X86_64) {
        int result;
        asm {
            mov EAX, a;
            add EAX, b;
            mov result, EAX;
        }
        return result;
    } else version (D_InlineAsm_X86) {
        int result;
        asm {
            mov EAX, a;
            add EAX, b;
            mov result, EAX;
        }
        return result;
    } else {
        return a + b;
    }
}

void main() {
    writeln(addFast(7, 5));
    writeln(addFast(-3, 9));
}
