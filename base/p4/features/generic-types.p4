#include <core.p4>

struct OptionalSlot<T> {
    bool hasItem;
    T    first;
}

T firstOrDefault<T>(in OptionalSlot<T> items, in T fallback) {
    return items.hasItem ? items.first : fallback;
}

control GenericTypesDemo(out bit<32> num, out bit<16> tag) {
    apply {
        OptionalSlot<bit<32>> present = { hasItem = true,  first = 32w10 };
        OptionalSlot<bit<16>> empty   = { hasItem = false, first = 16w0 };
        num = firstOrDefault<bit<32>>(present, 32w0);  // 10
        tag = firstOrDefault<bit<16>>(empty, 16w99);   // 99
    }
}
