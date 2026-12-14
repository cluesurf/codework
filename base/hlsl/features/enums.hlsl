enum TrafficLight {
    Red = 0,
    Yellow = 1,
    Green = 2
};

TrafficLight nextLight(TrafficLight light) {
    switch (light) {
        case Red:
            return Green;
        case Green:
            return Yellow;
        default:
            return Red;
    }
}

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = (uint)nextLight(Red);
    results[1] = (uint)nextLight(Green);
    results[2] = (uint)nextLight(Yellow);
}
