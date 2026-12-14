enum TrafficLight {
    Red,
    Yellow,
    Green,
};

TrafficLight next_light(TrafficLight light) {
    switch (light) {
    case Red:
        return Green;
    case Green:
        return Yellow;
    case Yellow:
    default:
        return Red;
    }
}

int main() {
    write("%d %d %d\n", next_light(Red), next_light(Green), next_light(Yellow));
    return 0;
}
