% Implicit expansion broadcasts compatible singleton dimensions automatically
matrix = [1, 2; 3, 4];
bias = [10, 20];
shifted = matrix + bias;

assert(isequal(shifted, [11, 22; 13, 24]));
