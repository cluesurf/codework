import std.stdio : writeln;

enum TrafficLight {
    red,
    yellow,
    green,
}

TrafficLight nextLight(TrafficLight light) {
    final switch (light) {
        case TrafficLight.red:
            return TrafficLight.green;
        case TrafficLight.green:
            return TrafficLight.yellow;
        case TrafficLight.yellow:
            return TrafficLight.red;
    }
}

void main() {
    writeln(nextLight(TrafficLight.red));
    writeln(nextLight(TrafficLight.green));
    writeln(nextLight(TrafficLight.yellow));
}
