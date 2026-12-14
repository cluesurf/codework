OPENQASM 3.0;
include "stdgates.inc";

gate bell a, b {
    h a;
    cx a, b;
}

def hello_length() -> uint[32] {
    array[uint[8], 13] message = {72, 101, 108, 108, 111, 44, 32, 119, 111, 114, 108, 100, 33};
    uint[32] count = 0;
    for uint[32] index in [0:12] {
        if (message[index] != 0) {
            count += 1;
        }
    }
    return count;
}
