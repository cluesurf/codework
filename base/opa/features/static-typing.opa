function int lineTotal(int unitPrice, int quantity) {
  unitPrice * quantity
}

int total = lineTotal(15, 3);
// lineTotal("15", 3) is rejected by Opa's static type checker before execution.
println("{total}");
