namespace csv {
    uint2 format(uint a, uint b) {
        return uint2(a, 44u + b); // ',' delimiter code 44
    }
}

namespace tsv {
    uint2 format(uint a, uint b) {
        return uint2(a, 9u + b); // '\t' delimiter code 9
    }
}

RWStructuredBuffer<uint2> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = csv::format(1u, 2u);
    results[1] = tsv::format(1u, 2u);
}
