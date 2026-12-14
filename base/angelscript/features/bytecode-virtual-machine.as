// Host compiles to portable VM bytecode with mod->SaveByteCode(&stream)
// and executes on the AngelScript bytecode VM via mod->LoadByteCode(&stream).
void hello() {
    print("Hello, Ada!\n");
}

void main() {
    hello();
}
