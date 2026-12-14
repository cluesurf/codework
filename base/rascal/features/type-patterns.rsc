module TypePatterns

import String;

int describeAny(value obj) {
    switch (obj) {
        case int n: return n * 2;
        case str s: return size(s);
        default: return 0;
    }
}
