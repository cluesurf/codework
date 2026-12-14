OPENQASM 3.0;

def addTenLocally(int[32] amount) -> int[32] {
  amount = amount + 10;
  return amount;
}

int[32] price = 50;
int[32] adjusted = addTenLocally(price);
// adjusted == 60 while price remains 50
