enum TrafficLight {
    LIGHT_RED,
    LIGHT_YELLOW,
    LIGHT_GREEN
};

static enum TrafficLight next_light(enum TrafficLight light) {
    switch (light) {
        case LIGHT_RED:
            return LIGHT_GREEN;
        case LIGHT_GREEN:
            return LIGHT_YELLOW;
        case LIGHT_YELLOW:
            return LIGHT_RED;
    }
    return LIGHT_RED;
}

__kernel void enums_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        out[0] = (int)next_light(LIGHT_RED);
        out[1] = (int)next_light(LIGHT_GREEN);
        out[2] = (int)next_light(LIGHT_YELLOW);
    }
}
