#if canImport(Darwin)
import Darwin
#else
import Glibc
#endif

// Direct native call to libc hypot with zero marshaling wrappers.
print(hypot(3.0, 4.0))
print(hypot(5.0, 12.0))
