// HLSL string literals support C escapes in preprocessor directives and annotations.
#define GREETING "Hello, \"world\"\n"
#pragma message(GREETING)

RWStructuredBuffer<uint> lengthOut : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    // Escaped bytes for "Hello, \"world\"\n" (15 bytes ending with ASCII 10 LF).
    uint chars[15] = { 72u, 101u, 108u, 108u, 111u, 44u, 32u, 34u, 119u, 111u, 114u, 108u, 100u, 34u, 10u };
    lengthOut[0] = (chars[14] == 10u) ? 15u : 0u;
}
