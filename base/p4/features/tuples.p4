#include <core.p4>

control TuplesDemo(out bit<24> nameBytes, out bit<16> year) {
    apply {
        // Heterogeneous pair ("Ada", 1843)
        tuple<bit<24>, bit<16>> pioneer = { 24w0x416461, 16w1843 };
        nameBytes = pioneer[0]; // 0x416461 ("Ada")
        year      = pioneer[1]; // 1843
    }
}
