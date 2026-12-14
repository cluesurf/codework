#include <core.p4>

extern void greet(in string name, in string punctuation = "!");

control DefaultArgumentsDemo() {
    apply {
        greet("Ada");      // uses default "!"
        greet("Ada", "?"); // overrides default with "?"
    }
}
