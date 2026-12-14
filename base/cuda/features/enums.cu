#include <cstdio>

enum class TrafficLight { Red, Yellow, Green };

__host__ __device__ TrafficLight nextLight(TrafficLight light) {
    switch (light) {
        case TrafficLight::Red: return TrafficLight::Green;
        case TrafficLight::Green: return TrafficLight::Yellow;
        case TrafficLight::Yellow: return TrafficLight::Red;
    }
    return TrafficLight::Red;
}

const char* lightName(TrafficLight light) {
    static constexpr const char* names[] = {"Red", "Yellow", "Green"};
    return names[static_cast<int>(light)];
}

int main() {
    std::printf(
        "%s %s %s\n",
        lightName(nextLight(TrafficLight::Red)),
        lightName(nextLight(TrafficLight::Green)),
        lightName(nextLight(TrafficLight::Yellow))
    );
}
