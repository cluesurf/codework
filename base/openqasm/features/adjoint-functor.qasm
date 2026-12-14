OPENQASM 3.0;
include "stdgates.inc";

gate rotate_z(angle theta) q {
  rz(theta) q;
}

qubit q;
rotate_z(pi / 4) q;
inv @ rotate_z(pi / 4) q;
bit result = measure q;
