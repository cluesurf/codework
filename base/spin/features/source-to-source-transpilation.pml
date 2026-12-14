// Transpiles Promela into readable C verifier source pan.c via: spin -a greeter.pml
active proctype Greeter() {
  printf("Hello, Ada!\n")
}
