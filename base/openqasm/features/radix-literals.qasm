OPENQASM 3.0;

int[32] fromBinary = 0b101010;
int[32] fromOctal = 0o52;
int[32] fromHex = 0x2A;

bool allEqual = (fromBinary == fromOctal) && (fromOctal == fromHex);
