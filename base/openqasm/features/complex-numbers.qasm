OPENQASM 3.0;

extern cabs(complex[float[64]]) -> float[64];

complex[float[64]] first = 3.0 + 4.0im;
complex[float[64]] second = 1.0 - 2.0im;

complex[float[64]] sum = first + second;
complex[float[64]] product = first * second;
float[64] magnitude = cabs(first);
