// Sign encoding: 1 = pos, 0 = zero, -1 = neg.
void record_sign(int n, inout int log[3], inout uint count) {
    if (n > 0) {
        log[count++] = 1;
    } else if (n == 0) {
        log[count++] = 0;
    } else {
        log[count++] = -1;
    }
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int log[3] = { 0, 0, 0 };
    uint count = 0u;
    record_sign(4, log, count);
    record_sign(0, log, count);
    record_sign(-9, log, count);
    results[0] = log[0];
    results[1] = log[1];
    results[2] = log[2];
}
