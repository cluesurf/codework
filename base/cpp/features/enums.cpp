#include <iostream>
#include <string_view>

enum class TrafficLight { Red, Yellow, Green };

TrafficLight nextLight(TrafficLight light) {
    switch (light) {
        case TrafficLight::Red:
            return TrafficLight::Green;
        case TrafficLight::Green:
            return TrafficLight::Yellow;
        case TrafficLight::Yellow:
            return TrafficLight::Red;
    }
}

std::string_view label(TrafficLight light) {
    switch (light) {
        case TrafficLight::Red: return "Red";
        case TrafficLight::Yellow: return "Yellow";
        case TrafficLight::Green: return "Green";
    }
}

int main() {
    std::cout << label(nextLight(TrafficLight::Red)) << ' '
              << label(nextLight(TrafficLight::Green)) << ' '
              << label(nextLight(TrafficLight::Yellow)) << '\n';
}
