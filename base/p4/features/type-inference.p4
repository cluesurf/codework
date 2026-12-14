#include <core.p4>

// P4_16 requires explicit local variable types, but infers generic type arguments
// and untyped integer literal widths from surrounding context.
T identity<T>(in T value) {
    return value;
}

struct triple_t {
    bit<32> a;
    bit<32> b;
    bit<32> c;
}

bit<32> sumDoubled() {
    // Untyped literals { 1, 2, 3 } infer bit<32> from triple_t
    triple_t items = { 1, 2, 3 };
    // Generic <bit<32>> type argument is deduced at each call site
    return (identity(items.a) * 2)
         + (identity(items.b) * 2)
         + (identity(items.c) * 2); // 12
}
