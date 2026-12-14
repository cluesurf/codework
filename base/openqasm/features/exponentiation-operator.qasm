OPENQASM 3.0;

int[32] rightAssoc = 2 ** 3 ** 2;
int[32] negatedPower = -2 ** 2;
bool verified = (rightAssoc == 512) && (negatedPower == -4);
