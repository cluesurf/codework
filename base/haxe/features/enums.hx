enum TrafficLight {
    Red;
    Yellow;
    Green;
}

class Main {
    static function nextLight(light:TrafficLight):TrafficLight {
        return switch (light) {
            case Red: Green;
            case Green: Yellow;
            case Yellow: Red;
        };
    }

    static function main() {
        trace(nextLight(Red));
        trace(nextLight(Green));
        trace(nextLight(Yellow));
    }
}
