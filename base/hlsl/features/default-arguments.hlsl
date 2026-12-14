// ASCII 33 is '!' and ASCII 63 is '?'.
int2 greet(int nameId, int punctuation = 33) {
    return int2(nameId, punctuation);
}

RWStructuredBuffer<int2> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = greet(1);
    results[1] = greet(1, 63);
}
