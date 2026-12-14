use CTypes;

extern "abs" proc c_abs(value: c_int): c_int;

const posFromNeg = c_abs(-42: c_int);
const posFromPos = c_abs(17: c_int);

assert(posFromNeg == 42 && posFromPos == 17);
writeln(posFromNeg, " ", posFromPos);
