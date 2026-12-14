// HLSL 2021 (-HV 2021) supports member operator overloading on structs.
struct Vec2 {
    float x;
    float y;

    Vec2 operator+(Vec2 rhs) {
        Vec2 sum = { x + rhs.x, y + rhs.y };
        return sum;
    }
};

RWStructuredBuffer<float2> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    Vec2 a = { 1.0f, 2.0f };
    Vec2 b = { 3.0f, 4.0f };
    Vec2 c = a + b;
    results[0] = float2(c.x, c.y);
}
