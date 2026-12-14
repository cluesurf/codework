OPENQASM 3.0;

// Distinct nominal scalar types (uint[32] vs angle[32] vs bit[32]) are incompatible
def closeAccount(uint[32] accountId) -> bool {
  return accountId > 0;
}

uint[32] account = 1;
angle[32] customerPhase = 1.0;

bool closed = closeAccount(account);
// Passing customerPhase directly to closeAccount is a static type error.
