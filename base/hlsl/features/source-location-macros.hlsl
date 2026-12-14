#define STR_EXPAND(x) #x
#define STR(x) STR_EXPAND(x)

uint logHere() {
#pragma message(__FILE__ ":" STR(__LINE__))
    return (uint)__LINE__;
}

RWStructuredBuffer<uint> lineOut : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    lineOut[0] = logHere();
}
