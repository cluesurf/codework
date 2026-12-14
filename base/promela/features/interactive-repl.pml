// Launch interactive SPIN simulation: spin -i interactive-repl.pml
init {
  int x = 21;
  int doubled = x * 2;
  printf("%d\n", doubled);
  assert(doubled == 42);
}
