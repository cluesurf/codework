#if canImport(Darwin)
import Darwin
#else
import Glibc
#endif

// Swift imports <math.h> directly via the Clang importer with zero manual externs.
let root = sqrt(81.0)
print(root)
