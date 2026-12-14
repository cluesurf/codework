#include <core.p4>

extern void describe(in int<32> number);
extern void describe(in string label);
extern void describe(in int<32> first, in int<32> second);

control OverloadResolutionDemo() {
    apply {
        describe(number = 32s42);
        describe(label = "hi");
        describe(32s3, 32s4);
    }
}
