// Compile to standalone native binary: spin -a hello.pml && cc -O2 -o hello pan.c
active proctype Hello() {
  printf("Hello, Ada!\n")
}
