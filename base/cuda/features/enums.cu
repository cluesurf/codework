#include <cstdio>

enum class TrafficLight { Red, Yellow, Green };

__host__ __device__ TrafficLight nextLight(TrafficLight light) {
    switch (light) {
        case TrafficLight::Red:
            return TrafficLight::Green;
        case TrafficLight::Green:
            return TrafficLight::Yellow;
        case TrafficLight::Yellow:
            return TrafficLight::Red;
    }
    return TrafficLight::Red;
}

const char* lightName(TrafficLight light) {
    switch (light) {
        case TrafficLight::Red: return "Red";
        case TrafficLight::Yellow: return "Yellow";
        case TrafficLight::Green: return "Green";
    }
    return "Red";
}

int main() {
    std::printf(
        "%s %s %s\n",
        lightName(nextLight(TrafficLight::Red)),
        lightName(nextLight(TrafficLight::Green)),
        lightName(nextLight(TrafficLight::Yellow))
    );
}
