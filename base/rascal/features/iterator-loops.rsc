module IteratorLoop

import String;

int totalLength() {
    list[str] words = ["ant", "bear", "cat"];
    int total = 0;
    for (str w <- words) {
        total += size(w);
    }
    return total;
}
