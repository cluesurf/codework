import std.stdio : writeln;

struct PointStruct {
    int x;
}

class PointClass {
    int x;

    this(int x) {
        this.x = x;
    }
}

void main() {
    auto originalStruct = PointStruct(1);
    auto copyStruct = originalStruct;
    copyStruct.x = 99;

    auto originalClass = new PointClass(1);
    auto copyClass = originalClass;
    copyClass.x = 99;

    writeln(originalStruct.x, " ", copyStruct.x);
    writeln(originalClass.x, " ", copyClass.x);
}
