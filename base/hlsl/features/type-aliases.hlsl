typedef float2 Point2D;

float manhattan(Point2D p) {
    return abs(p.x) + abs(p.y);
}

RWStructuredBuffer<float> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    float2 plain = float2(3.0f, 4.0f);
    results[0] = manhattan(plain);
}
