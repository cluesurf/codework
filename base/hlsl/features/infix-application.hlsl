// HLSL 2021 (-HV 2021) member operator overloading enables infix application.
struct DividesOp {
    bool apply(int a, int b) { return a != 0 && (b % a) == 0; }
};

struct InfixLeft {
    int left;
    DividesOp op;
    bool operator>(int right) { return op.apply(left, right); }
};

struct IntArg {
    int value;
    InfixLeft operator<(DividesOp op) { InfixLeft p = { value, op }; return p; }
};

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    DividesOp divides;
    IntArg three = { 3 }, five = { 5 };
    results[0] = (three < divides > 12) ? 1u : 0u;
    results[1] = (five < divides > 12) ? 1u : 0u;
}
