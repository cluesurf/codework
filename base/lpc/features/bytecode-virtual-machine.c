// Compiled on load to LPC VM bytecode by the driver (FluffOS / LDMud)
void main() {
  write("Hello, Ada!\n");
}

void run_on_vm() {
  object prog = load_object("/cmd/hello");
  dump_prog(prog);
  prog->main();
}
