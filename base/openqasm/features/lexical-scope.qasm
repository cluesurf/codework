OPENQASM 3.0;

int[32] base = 10;

def addBase(int[32] x) -> int[32] {
  return x + base;
}

def caller() -> int[32] {
  int[32] base = 100;
  return addBase(5);
}

int[32] answer = caller();
