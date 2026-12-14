OPENQASM 3.0;
include "code.qasm";

array[int[64], 8] left_vector = {1, 2, 3, 4, 5, 6, 7, 8};
array[int[64], 8] right_vector = {10, 20, 30, 40, 50, 60, 70, 80};

int[64] result = dot_product_8(left_vector, right_vector);
bit verified = (result == 2040);
