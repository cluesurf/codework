OPENQASM 3.0;

uint[5] low = 12;
uint[5] high = 7;
uint[5] sum = low + high;

int[12] minSigned = -2048;
int[12] maxSigned = 2047;

uint[5] wrapped = uint[5](31) + uint[5](1);
