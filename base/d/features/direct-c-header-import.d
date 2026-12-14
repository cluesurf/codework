// With ImportC, a C file `c_math.c` containing `#include <math.h>` can be
// compiled and imported directly without manual extern(C) bindings:
//   dmd direct-c-header-import.d c_math.c
import c_math : sqrt;
import std.stdio : writeln;

void main() {
    writeln(sqrt(81.0));
}
