#include <stdio.h>

enum TrafficLight { RED, YELLOW, GREEN };

static enum TrafficLight next_light(enum TrafficLight light) {
    switch (light) {
    case RED: return GREEN;
    case GREEN: return YELLOW;
    case YELLOW: return RED;
    }
    return RED;
}

int main(void) {
    printf("%d %d %d\n", next_light(RED), next_light(GREEN), next_light(YELLOW));
    return 0;
}
