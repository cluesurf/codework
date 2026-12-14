#include <core.p4>

enum TempTier {
    Hot,
    Mild,
    Cold
}

TempTier classify(in int<32> temp) {
    TempTier tier = (temp >= 32s30) ? TempTier.Hot
                  : (temp >= 32s15) ? TempTier.Mild
                  : TempTier.Cold;
    return tier;
}

control ConditionalExprDemo(out TempTier a, out TempTier b, out TempTier c) {
    apply {
        a = classify(32s32); // Hot
        b = classify(32s20); // Mild
        c = classify(32s5);  // Cold
    }
}
