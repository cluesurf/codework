uint platform_sep() {
#ifdef TARGET_WINDOWS
    return 92u; // '\'
#else
    return 47u; // '/'
#endif
}

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = platform_sep();
}
