import std.stdio : writeln;

int fillScratchSum() {
    ubyte[4] scratch = void;
    scratch[0] = 1;
    scratch[1] = 2;
    scratch[2] = 3;
    scratch[3] = 4;

    int total = 0;
    foreach (octet; scratch) {
        total += octet;
    }
    return total;
}

void main() {
    writeln(fillScratchSum());
}
