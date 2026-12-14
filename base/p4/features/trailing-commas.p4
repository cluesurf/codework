#include <core.p4>

// P4_16 permits trailing commas in multi-line enum, list, and struct literals.
enum Color {
    Red,
    Green,
    Blue,
}

const list<string> colors = {
    "red",
    "green",
    "blue",
};

struct color_pair_t {
    Color first;
    Color second;
}

extern void joinTwo(in string first, in string second);

control TrailingCommasDemo(out color_pair_t pair) {
    apply {
        pair = {
            first  = Color.Red,
            second = Color.Blue,
        };
        joinTwo("red", "blue");
    }
}
