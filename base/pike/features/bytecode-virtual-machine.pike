// Precompile to portable Pike bytecode and execute on the Pike VM:
//   pike -x dump hello.pike
//   pike hello.pike
void hello() {
    write("Hello, Ada!\n");
}

int main() {
    hello();
    return 0;
}
