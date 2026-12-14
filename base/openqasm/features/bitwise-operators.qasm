OPENQASM 3.0;

uint[4] maskA = 0b1100;
uint[4] maskB = 0b1010;

uint[4] bitAnd = maskA & maskB;
uint[4] bitOr = maskA | maskB;
uint[4] bitXor = maskA ^ maskB;
uint[4] bitNotA = (~maskA) & 0b1111;
