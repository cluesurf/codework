OPENQASM 3.0;
include "stdgates.inc";

qubit pool;
output bit result;

{
  let q = pool;
  h q;
  result = measure q;
  reset q;
}
