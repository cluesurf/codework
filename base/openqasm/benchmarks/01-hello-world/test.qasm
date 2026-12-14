OPENQASM 3.0;
include "code.qasm";

qubit[2] pair;
bit[2] outcome;

bell pair[0], pair[1];
outcome = measure pair;

uint[32] expected_length = hello_length();
bit parity_match = (outcome[0] == outcome[1]);
