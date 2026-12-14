typedef float Meters;

float walkDistance(Meters distance) {
    return distance;
}

RWStructuredBuffer<float> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int wholeSteps = 5;
    Meters explicitMeters = 12.0f;
    // int implicitly converts to Meters (float) at the call site.
    results[0] = walkDistance(wholeSteps);
    results[1] = walkDistance(explicitMeters);
}
