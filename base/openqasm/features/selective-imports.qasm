OPENQASM 3.0;

// Declare only the selected external functions from the stats library
extern min(int[32], int[32]) -> int[32];
extern max(int[32], int[32]) -> int[32];

int[32] smallest = min(3, 7);
int[32] largest = max(3, 7);
// Referencing undeclared abs(-3) produces an unbound-name error.
