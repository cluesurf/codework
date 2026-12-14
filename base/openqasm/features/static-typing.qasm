OPENQASM 3.0;

def lineTotal(int[32] unitPrice, int[32] quantity) -> int[32] {
  return unitPrice * quantity;
}

int[32] total = lineTotal(15, 3);
output int[32] result;
result = total;
