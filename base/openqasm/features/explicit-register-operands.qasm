OPENQASM 3.0;
include "stdgates.inc";

// Address physical hardware qubit registers $0 and $1 directly
x $0;
cx $0, $1;

bit[2] readout;
readout[0] = measure $0;
readout[1] = measure $1;
