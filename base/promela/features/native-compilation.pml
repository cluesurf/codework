// Compile to standalone native binary: spin -a hello.pml && cc -O2 -o pan pan.c && ./pan
active proctype Main() {
  printf("Hello, Ada!\n");
}
