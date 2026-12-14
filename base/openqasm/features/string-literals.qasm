OPENQASM 3.0;
include "stdgates.inc";

// Quoted string literals in directives and ASCII bytes for Hello, "world"\n
pragma greeting "Hello, \"world\"\n"

array[uint[8], 15] greeting = {
  72, 101, 108, 108, 111, 44, 32,
  34, 119, 111, 114, 108, 100, 34, 10
};

bool endsWithNewline = (greeting[14] == 10);
